import type { useFileModal } from './vue-hook/useFileModal';

/** ファイル用モーダル */
let fileModalStatic: ReturnType<typeof useFileModal>;

/** ファイル管理のセットアップ */
export function setupFile(fileModalArg: ReturnType<typeof useFileModal>) {
  fileModalStatic = fileModalArg;
}

/** ファイルPopup */
export async function openFile(initialValue: string = '') {
  return await fileModalStatic.open(initialValue);
}
