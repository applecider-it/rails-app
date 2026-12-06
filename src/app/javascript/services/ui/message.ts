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

/** トースト設定 */
export function toastConfig() {
  return toastStatic.toastConfig;
}

/** ローディング画面のオンオフ */
export function setIsLoading(isLoading: boolean) {
  loadingStatic.setIsLoading(isLoading);
}
