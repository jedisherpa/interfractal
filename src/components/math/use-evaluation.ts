import { useEffect, useMemo, useRef, useState } from "react";
import { evaluateShell } from "../../lib/math/kernel.ts";
import { evaluateSelection } from "../../lib/math/selection.ts";
import type {
  ShellEvaluation,
  ShellParameters,
  SelectionParameters,
  ThresholdEvaluation,
} from "../../lib/math/types.ts";

interface Evaluation {
  key: string;
  shell?: ShellEvaluation;
  selection?: ThresholdEvaluation;
  error?: string;
}

export function useEvaluation(shell: ShellParameters, selection: SelectionParameters): Evaluation {
  const { innerRadius, outerRadius, capAngle, decayRate, duration } = shell;
  const { massFraction, sourceOffset } = selection;
  // The shell benchmark is inexpensive, and its closed form and independent
  // quadrature should describe this frame even while the selection worker runs.
  const shellResult = useMemo(() => {
    try {
      return {
        shell: evaluateShell({ innerRadius, outerRadius, capAngle, decayRate, duration }),
      };
    } catch (error) {
      return { error: error instanceof Error ? error.message : "Evaluation failed." };
    }
  }, [innerRadius, outerRadius, capAngle, decayRate, duration]);
  const key = JSON.stringify({ shell, selection });
  const selectionRequest = useMemo(
    () => ({
      key: JSON.stringify({ innerRadius, outerRadius, massFraction, sourceOffset }),
      // Selection is over the complete shell. Cap and history parameters are
      // not constraints in that optimization; use valid neutral values because
      // the shared worker also validates/evaluates its supplied shell.
      shell: { innerRadius, outerRadius, capAngle: Math.PI, decayRate: 0, duration: 0 },
      selection: { massFraction, sourceOffset },
    }),
    [innerRadius, outerRadius, massFraction, sourceOffset],
  );
  const request = useRef(selectionRequest);
  request.current = selectionRequest;
  const worker = useRef<Worker | null>(null);
  const [result, setResult] = useState<Pick<Evaluation, "key" | "selection" | "error"> | null>(
    null,
  );

  useEffect(() => {
    let alive = true;
    const fallback = () => {
      const current = request.current;
      try {
        const next = {
          key: current.key,
          selection: evaluateSelection(current.shell, current.selection),
        };
        if (alive && request.current.key === next.key) setResult(next);
      } catch (error) {
        if (alive)
          setResult({
            key: current.key,
            error: error instanceof Error ? error.message : "Evaluation failed.",
          });
      }
    };
    try {
      const instance = new Worker(
        new URL("../../workers/math-evaluator.worker.ts", import.meta.url),
        { type: "module" },
      );
      worker.current = instance;
      instance.onmessage = (event: MessageEvent<Evaluation>) => {
        if (alive && worker.current === instance && event.data.key === request.current.key)
          setResult({
            key: event.data.key,
            selection: event.data.selection,
            error: event.data.error,
          });
      };
      instance.onerror = () => {
        if (!alive || worker.current !== instance) return;
        instance.terminate();
        worker.current = null;
        fallback();
      };
    } catch {
      worker.current = null;
    }
    return () => {
      alive = false;
      worker.current?.terminate();
      worker.current = null;
    };
  }, []);

  useEffect(() => {
    const current = request.current;
    if (worker.current) {
      try {
        worker.current.postMessage(current);
        return;
      } catch {
        worker.current.terminate();
        worker.current = null;
      }
    }
    // The same current-state key guard is used with or without Worker support.
    try {
      const next = {
        key: current.key,
        selection: evaluateSelection(current.shell, current.selection),
      };
      if (request.current.key === next.key) setResult(next);
    } catch (error) {
      if (request.current.key === current.key)
        setResult({
          key: current.key,
          error: error instanceof Error ? error.message : "Evaluation failed.",
        });
    }
  }, [selectionRequest]);

  if ("error" in shellResult) return { key, error: shellResult.error };
  const currentSelection = result?.key === selectionRequest.key ? result : null;
  return {
    key,
    shell: shellResult.shell,
    selection: currentSelection?.selection,
    error: currentSelection?.error,
  };
}
