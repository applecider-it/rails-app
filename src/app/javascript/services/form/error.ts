/** エラーオブジェクトから、1つ目のエラーを返す */
export function firstError(errors: Record<string, string[]>) {
  const flat = Object.values(errors).flat();
  return flat[0];
}
