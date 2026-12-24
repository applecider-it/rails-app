import { getAppInfo } from "@/services/application/application";

const isDebug = getAppInfo().js_debug;

/** デバッグモードの場合だけトレースする */
export function traceLog(...arr: unknown[]) {
  if (!isDebug) return;

  // new Error().stack の 0行目はメッセージ、1行目は traceLog 自身、2行目が呼び出し元
  const caller = new Error().stack?.split('\n')[2]?.trim();
  console.log(...arr, `\n${caller}`);
}
