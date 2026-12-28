import { getCurrentAdminUser } from '@/services/admin/application/application';
import { CurrentAdminUser } from '@/services/admin/application/types';

import { Comment } from '../../types.js';

/**
 * メイン管理
 */
export function useMain(target_id: string) {
  const currentAdminUser = getCurrentAdminUser() as CurrentAdminUser;

  /** 編集できるか確認 */
  const checkEdit = (comment: Comment) => {
    // return true;  // APIテスト用
    if (currentAdminUser.is_superuser) return true;
    if (currentAdminUser.id === comment.admin_user.id) return true;
    return false;
  };

  return {
    target_id,
    checkEdit,
  };
}
