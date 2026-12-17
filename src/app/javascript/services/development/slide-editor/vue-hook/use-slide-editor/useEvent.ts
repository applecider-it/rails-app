import { onMounted, onUnmounted, Ref } from 'vue';

import { useMain } from './useMain';

/**
 * イベント管理用Hook
 */
export function useEvent(
  main: ReturnType<typeof useMain>,
  deleteSelectedElement: () => void,
) {
  const { selectedId } = main;

  /** キーダウンイベント */
  const handleKeyDown = (e: KeyboardEvent) => {
    // 入力関連の場合は無視
    if (['INPUT', 'TEXTAREA'].includes((e.target as HTMLElement).tagName)) {
      return;
    }

    // Deleteキー押下時に要素を削除
    if (e.key === 'Delete' && selectedId.value) {
      deleteSelectedElement();
    }
  };

  onMounted(() => {
    window.addEventListener('keydown', handleKeyDown);
  });
  onUnmounted(() => {
    window.removeEventListener('keydown', handleKeyDown);
  });
}
