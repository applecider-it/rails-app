import { ref, nextTick } from 'vue';

import { setIsLoading, showToast } from '@/services/ui/message';

import { updateTweet } from '../../tweet/api';
import type { useList } from './useList';

import { Tweet } from '../../types';

/**
 * 更新管理
 */
export function useUpdate(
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
      await updateTweet(selectedId.value, content.value);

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
  const setUpdate = async (tweet: Tweet) => {
    selectedId.value = tweet.id;
    content.value = tweet.content;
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
