import { onMounted, onUnmounted, Ref } from 'vue';

/**
 * イベント管理用Hook
 */
export function useEvent(
  getSelectedId: () => Ref<string | null>,
  deleteSelectedElement: () => void,
) {
  /** キーダウンイベント */
  const handleKeyDown = (e: KeyboardEvent) => {
    // 入力関連の場合は無視
    if (['INPUT', 'TEXTAREA'].includes((e.target as HTMLElement).tagName)) {
      return;
    }

    // Deleteキー押下時に要素を削除
    if (e.key === 'Delete' && getSelectedId().value) {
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
