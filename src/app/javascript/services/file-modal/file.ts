import type { useFileModal } from './vue-hook/useFileModal';

/** 画像用モーダル */
let fileModalStatic: ReturnType<typeof useFileModal>;

/** 画像管理のセットアップ */
export function setupFile(fileModalArg: ReturnType<typeof useFileModal>) {
  fileModalStatic = fileModalArg;
}

/** 画像Popup */
export async function openFile(initialValue: string = '') {
  return await fileModalStatic.open(initialValue);
}
