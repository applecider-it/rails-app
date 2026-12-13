export function traceLog(...arr: unknown[]) {
  if (import.meta.env.VITE_DEBUG === 'true') {
    console.log(...arr);
  }
}
