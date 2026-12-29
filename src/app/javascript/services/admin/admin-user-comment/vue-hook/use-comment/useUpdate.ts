import { ref, nextTick } from 'vue';

import { setIsLoading, showToast } from '@/services/ui/message';

import { updateComment } from '../../comment/api';
import type { useList } from './useList';
import type { useMain } from './useMain';

import { Comment } from '../../types';

/**
 * 更新管理
 */
export function useUpdate(
  main: ReturnType<typeof useMain>,
  refreshList: ReturnType<typeof useList>['refreshList'],
) {
  type Errors = {
    content?: string[];
  };

  const selectedId = ref<number>(0);
  const content = ref<string>('');
  const errors = ref<Errors>({});
  const textareaRef = ref<HTMLTextAreaElement | null>(null);

  /** 更新処理 */
  const onSubmit = async () => {
    setIsLoading(true);

    try {
      await updateComment(selectedId.value, content.value);

      errors.value = {};

      showToast('更新しました。');

      cancelUpdate();

      refreshList();
    } catch (error: any) {
      if (error.response?.status === 422) {
        errors.value = error.response.data.errors;
      }
    } finally {
      setIsLoading(false);
    }
  };

  /** 更新対象を設定 */
  const setUpdate = async (comment: Comment) => {
    selectedId.value = comment.id;
    content.value = comment.content;
    errors.value = {};

    // フォーカス
    await nextTick();
    textareaRef.value?.focus();
  };

  /** 更新をキャンセル */
  const cancelUpdate = async () => {
    content.value = '';
    selectedId.value = 0;
  };

  return {
    onSubmit,
    content,
    errors,
    textareaRef,
    setUpdate,
    selectedId,
    cancelUpdate,
  };
}
