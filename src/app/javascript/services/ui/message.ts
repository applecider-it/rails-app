import { useToast } from './vue-hook/useToast';
import { useLoading } from './vue-hook/useLoading';

/** トーストHook */
let toastStatic: ReturnType<typeof useToast>;
/** ローディングHook */
let loadingStatic: ReturnType<typeof useLoading>;

/** メッセージ管理のセットアップ */
export function setupMessage(
  toastArg: ReturnType<typeof useToast>,
  loadingArg: ReturnType<typeof useLoading>,
) {
  toastStatic = toastArg;
  loadingStatic = loadingArg;
}

/** トースト出力 */
export function showToast(message: string, type: string = 'notice') {
  toastStatic.showToast(message, type);
}

/** ローディング画面のオンオフ */
export function setIsLoading(val: boolean) {
  loadingStatic.setIsLoading(val);
}

/** ローディング画面が表示されているかを返す */
export function isLoading() {
  return loadingStatic ? loadingStatic.isLoading.value : false;
}
