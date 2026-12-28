import { getCurrentUser } from '@/services/application/application';
import { User } from '@/services/application/types';

import { Tweet } from '../../types.js';

/**
 * メイン管理
 */
export function useMain() {
  const currentUser = getCurrentUser() as User;

  /** 編集できるか確認 */
  const checkEdit = (tweet: Tweet) => {
    // return true;  // APIテスト用
    if (currentUser.id === tweet.user.id) return true;
    return false;
  };

  return {
    checkEdit,
  };
}
