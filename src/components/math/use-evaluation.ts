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

export function useEvaluation(shell: ShellParameters, selection: SelectionParameters) {
  const key = useMemo(() => JSON.stringify({ shell, selection }), [shell, selection]);
  const request = useRef({ key, shell, selection });
  request.current = { key, shell, selection };
  const worker = useRef<Worker | null>(null);
  const [result, setResult] = useState<Evaluation | null>(null);

  useEffect(() => {
    let alive = true;
    const fallback = () => {
      const current = request.current;
      try {
        const next = {
          key: current.key,
          shell: evaluateShell(current.shell),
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
        if (alive && event.data.key === request.current.key) setResult(event.data);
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
    if (worker.current) worker.current.postMessage(current);
    else {
      try {
        setResult({
          key,
          shell: evaluateShell(current.shell),
          selection: evaluateSelection(current.shell, current.selection),
        });
      } catch (error) {
        setResult({ key, error: error instanceof Error ? error.message : "Evaluation failed." });
      }
    }
  }, [key]);

  return result?.key === key ? result : null;
}
