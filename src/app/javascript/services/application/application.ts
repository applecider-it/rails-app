import { createApp } from 'vue';

import AppCommon from './vue/AppCommon.vue';
import { getMetaJson } from '@/services/data/html';

import { CurrentUser } from './types';

/** アプリケーション情報 */
type AppInfo = {
  urls: {
    /** ファイルモーダル用API。管理画面とサイトでは別のURLになる。 */
    stored_files: string;
  };

  /** Pusherクライアント用 */
  pusher: {
    key: string;
    host: string;
    port: number;
    tls: boolean;
    cluster: string;
    is_pusher: boolean;
  };

  /** JSデバッグ */
  js_debug: boolean;

  /** 管理画面のURLプレフィックス（管理画面のみ） */
  admin_path_prefix: string;
};

/**
 * ログインユーザーを返す。
 */
export function getCurrentUser(): CurrentUser | null {
  return getMetaJson('app-user');
}

/**
 * アプリケーション情報を返す。
 */
export function getAppInfo(): AppInfo {
  return getMetaJson('app-info');
}

/** アプリケーション用ヘッダー */
export const getAppHeader = (): HTMLElement | null => {
  return document.getElementById('app-layout-header');
};

/** 共通JSの初期化 */
export function setupContainerCommon() {
  const el = document.getElementById('app-container-common');
  if (el) {
    createApp(AppCommon).mount(el);
  }
}
