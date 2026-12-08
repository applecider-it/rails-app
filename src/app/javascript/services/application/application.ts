import { getMetaJson } from '@/services/data/html';

import { User } from './types';

type AppInfo = {
  urls: {
    /** ファイルモーダル用API。管理画面とサイトでは別のURLになる。 */
    stored_files_index: string;
  };
};

/**
 * ログインユーザーを返す。
 */
export function getCurrentUser(): User | null {
  return getMetaJson('app-user');
}

/**
 * アプリケーション情報を返す。
 */
export function getAppInfo(): AppInfo {
  return getMetaJson('app-info');
}
