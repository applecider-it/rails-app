import { createApp } from 'vue';

import AppCommon from './vue/AppCommon.vue';
import { getMetaJson } from '@/services/data/html';

import { CurrentAdminUser } from './types';

/**
 * ログイン中の管理者を返す。
 */
export function getCurrentAdminUser(): CurrentAdminUser | null {
  return getMetaJson('app-admin-user');
}

/** 共通JSの初期化 */
export function setupContainerCommon() {
  const el = document.getElementById('app-container-common');
  if (el) {
    createApp(AppCommon).mount(el);
  }
}
