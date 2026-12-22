import { setIsLoading, showToast } from '@/services/ui/message';

import { destroyTweet } from '../../tweet/api';
import type { useList } from './useList';

/**
 * 削除管理
 */
export function useDestroy(
  refreshList: ReturnType<typeof useList>['refreshList'],
) {
  /** 削除 */
  const onDestroy = async (id: number) => {
    if (!confirm('削除しますか？')) return;

    setIsLoading(true);

    try {
      await destroyTweet(id);

      showToast('削除しました。');

      refreshList();
    } catch (error: any) {
      throw error;
    } finally {
      setIsLoading(false);
    }
  };

  return {
    onDestroy,
  };
}
