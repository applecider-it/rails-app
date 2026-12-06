import { getMetaJson } from '@/services/data/html';

import { AdminUser } from './types';

/**
 * ログイン中の管理者を返す。
 */
export function getCurrentAdminUser(): AdminUser | null {
  return getMetaJson('app-admin-user');
}

/**
 * 管理画面情報を返す。
 */
export function getAdminInfo(): any {
  return getMetaJson('app-admin-info');
}
