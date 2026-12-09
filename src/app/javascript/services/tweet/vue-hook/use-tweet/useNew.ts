import { ref, onMounted, nextTick } from 'vue';

import { setIsLoading, showToast } from '@/services/ui/message';

import type TweetClient from '../../tweet/TweetClient';

export function useNew(tweetClient: TweetClient) {
  type Errors = {
    content?: string[];
  };

  const content = ref<string>('');
  const errors = ref<Errors>({});
  const textareaRef = ref<HTMLTextAreaElement | null>(null);

  onMounted(() => {
    console.log('init new');
  });

  /** 送信 */
  const onSubmit = async () => {
    setIsLoading(true);

    try {
      await tweetClient.sendTweet(content.value);

      errors.value = {};

      showToast('ツイートしました。');

      content.value = '';

      tweetClient.refreshList({ resetPage: true });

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
  };
}
