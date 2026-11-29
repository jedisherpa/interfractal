import { evaluateShell } from "../lib/math/kernel.ts";
import { evaluateSelection } from "../lib/math/selection.ts";
import type { ShellParameters, SelectionParameters } from "../lib/math/types.ts";

self.onmessage = (
  event: MessageEvent<{ key: string; shell: ShellParameters; selection: SelectionParameters }>,
) => {
  const { key, shell, selection } = event.data;
  try {
    self.postMessage({
      key,
      shell: evaluateShell(shell),
      selection: evaluateSelection(shell, selection),
    });
  } catch (error) {
    self.postMessage({ key, error: error instanceof Error ? error.message : "Evaluation failed." });
  }
};
