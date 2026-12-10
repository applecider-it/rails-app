import { ref, onMounted, onUnmounted } from 'vue';

import { getAppHeader } from '@/services/application/application';

import type { Toast } from '../types';

let cnt = 0;

/** 遅延実行までの待機時間(ms) */
const DEBOUNCE_MS = 200;

/** トースト用フック */
export function useToast() {
  const toasts = ref<Toast[]>([]);

  const margin = 16;
  const topPx = ref(margin);

  let resizeObserver: ResizeObserver | null = null;

  /** タイマーID（待機中でなければ undefined） */
  let timerId: ReturnType<typeof setTimeout> | undefined;

  /** Top位置更新 */
  const updateTop = () => {
    //console.log('updateTop');
    const header = getAppHeader();
    if (!header) return;
    const bottom = header.getBoundingClientRect().bottom;
    topPx.value = Math.max(bottom, 0) + margin; // ヘッダーの下 + 余白
  };

  /**
   * 遅延実行つきの更新（scroll / resize用）
   *
   * イベントが来るたびにタイマーをリセットし、
   * 最後のイベントから DEBOUNCE_MS 経過したら updateTop() を1回だけ実行する。
   */
  const scheduleUpdate = () => {
    // 待機中のタイマーがあれば取り消す（リセット）
    clearTimeout(timerId);

    // あらためて DEBOUNCE_MS 後に実行を予約
    timerId = setTimeout(() => {
      timerId = undefined;
      updateTop();
    }, DEBOUNCE_MS);
  };

  /** トースト追加 */
  function showToast(message: string, type: string = 'notice') {
    // 表示の瞬間は即時に位置を更新
    updateTop();

    const id = cnt++;
    toasts.value.push({ id, message, type });

    // 自動削除
    setTimeout(() => {
      toasts.value = toasts.value.filter((toast) => toast.id !== id);
    }, 4000);
  }

  onMounted(() => {
    updateTop();

    // ヘッダーの高さ変化を監視
    const header = getAppHeader();
    if (header) {
      resizeObserver = new ResizeObserver(scheduleUpdate);
      resizeObserver.observe(header);
    }

    window.addEventListener('scroll', scheduleUpdate, { passive: true });
    window.addEventListener('resize', scheduleUpdate, { passive: true });
  });

  onUnmounted(() => {
    resizeObserver?.disconnect();
    clearTimeout(timerId);
    window.removeEventListener('scroll', scheduleUpdate);
    window.removeEventListener('resize', scheduleUpdate);
  });

  return {
    toasts,
    showToast,
    topPx,
  };
}
