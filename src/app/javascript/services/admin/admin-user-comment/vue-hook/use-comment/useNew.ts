import { ref, nextTick } from 'vue';

import { setIsLoading, showToast } from '@/services/ui/message';

import { sendComment } from '../../comment/api';
import type { useList } from './useList';
import type { useMain } from './useMain';

/**
 * 新規作成管理
 */
export function useNew(
  main: ReturnType<typeof useMain>,
  refreshList: ReturnType<typeof useList>['refreshList'],
) {
  type Errors = {
    content?: string[];
  };

  const content = ref<string>('');
  const errors = ref<Errors>({});
  const textareaRef = ref<HTMLTextAreaElement | null>(null);

  /** 送信 */
  const onSubmit = async () => {
    setIsLoading(true);

    try {
      await sendComment(main.target_id, content.value);

      errors.value = {};

      showToast('コメントを追加しました。');

      content.value = '';

      refreshList({ resetPage: true });

      // フォーカスを戻す
      await nextTick();
      textareaRef.value?.focus();
    } catch (error: any) {
      if (error.response?.status === 422) {
        errors.value = error.response.data.errors;
      }
    } finally {
      setIsLoading(false);
    }
  };

  return {
    onSubmit,
    content,
    errors,
    textareaRef,
  };
}
