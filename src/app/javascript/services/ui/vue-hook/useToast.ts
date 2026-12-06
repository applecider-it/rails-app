import { ref, reactive, onMounted, onUnmounted } from 'vue';

import { getAppHeader } from '@/services/system/html';

import type { Toast } from '../types';

let cnt = 0;

/** トースト用フック */
export function useToast() {
  const toasts = ref<Toast[]>([]);

  const margin = 16;

  const topPx = ref(margin);

  /** Top位置更新 */
  const updateTop = () => {
    const header = getAppHeader();
    //console.log({ header });
    if (!header) return;
    const bottom = header?.getBoundingClientRect().bottom ?? 0;
    topPx.value = Math.max(bottom, 0) + margin; // ヘッダーの下 + 余白
  };

  /** トースト追加 */
  function showToast(message: string, type: string = 'notice') {
    const id = cnt++;

    toasts.value.push({ id, message, type });

    // 自動削除
    setTimeout(() => {
      toasts.value = toasts.value.filter((toast) => toast.id !== id);
    }, 4000);
  }

  const onScroll = () => {
    updateTop();
  };

  const onResize = () => {
    updateTop();
  };

  onMounted(() => {
    updateTop();

    window.addEventListener('scroll', onScroll, { passive: true });
    window.addEventListener('resize', onResize, { passive: true });
  });

  onUnmounted(() => {
    window.removeEventListener('scroll', onScroll);
    window.removeEventListener('resize', onResize);
  });

  return {
    toasts,
    showToast,
    topPx,
  };
}
