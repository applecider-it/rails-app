import { ref, onMounted, onUnmounted, watch, computed } from 'vue';

import { isPWA } from '../appli';

/**
 * アプリ管理用フック
 *
 * ロケーションバー等の「アプリで開く」で開いた時や、インストール直後の「アプリで開く」で開いた時は、
 * JSの状態が変更されないため、変更処理が必要な時に使う。
 * 
 * PWAだとメニューからブラウザに戻ることもできる。
 */
export function useAppli(callback: (flg: boolean) => void) {
  const pwa = ref(isPWA());
  const mediaQuery = window.matchMedia('(display-mode: standalone)');

  const callbackRefresh = (e: MediaQueryListEvent) => {
    console.log('useAppli::callbackRefresh');

    pwa.value = isPWA();

    onPwaChange(pwa.value);
  };

  const isActive = computed(() => pwa.value);

  const onPwaChange = (flg: boolean) => {
    callback(flg);
  };

  onMounted(() => {
    console.log('useAppli::onMounted');

    mediaQuery.addEventListener('change', callbackRefresh);
  });

  onUnmounted(() => {
    console.log('useAppli::onUnmounted');

    mediaQuery.removeEventListener('change', callbackRefresh);
  });

  return { isActive };
}
