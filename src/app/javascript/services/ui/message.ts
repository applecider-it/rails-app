import { useToast } from './vue-hook/useToast';

/** トースト出力 */
let toastStatic: ReturnType<typeof useToast>;
/** ローディング画面のオンオフ */
let setIsLoadingStatic: (value: boolean) => void;

/** メッセージ管理のセットアップ */
export function setupMessage(
  toastArg: ReturnType<typeof useToast>,
  setIsLoadingArg: (value: boolean) => void,
) {
  toastStatic = toastArg;
  setIsLoadingStatic = setIsLoadingArg;
}

/** トースト出力 */
export function showToast(message: string, type: string = 'notice') {
  toastStatic.showToast(message, type);
}

/** トースト設定 */
export function toastConfig() {
  return toastStatic.toastConfig;
}

/** ローディング画面のオンオフ */
export function setIsLoading(isLoading: boolean) {
  setIsLoadingStatic(isLoading);
}
