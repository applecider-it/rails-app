import { setIsLoading, showToast } from '@/services/ui/message';

import { destroyComment } from '../../comment/api';
import type { useList } from './useList';
import type { useMain } from './useMain';

/**
 * 削除管理
 */
export function useDestroy(
  main: ReturnType<typeof useMain>,
  refreshList: ReturnType<typeof useList>['refreshList'],
) {
  /** 削除 */
  const onDestroy = async (id: number) => {
    if (!confirm('削除しますか？')) return;

    setIsLoading(true);

    try {
      await destroyComment(id);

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
