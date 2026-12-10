import { createApp } from 'vue';

import AppCommon from './vue/AppCommon.vue';

/** アプリケーション用ヘッダー */
export const getAppHeader = (): HTMLElement | null => {
  return document.querySelector<HTMLElement>('header#app-layout-header');
};

/** 共通JSの初期化 */
export function setupContainerCommon() {
  const el = document.getElementById('app-container-common');
  if (el) {
    createApp(AppCommon).mount(el);
  }
}
