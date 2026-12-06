<script setup lang="ts">
import { ref, onMounted, nextTick } from 'vue';

import { setIsLoading, showToast } from '@/services/ui/message';
import FieldError from '@/services/form/vue/FieldError.vue';

import type TweetClient from '../../TweetClient';

type Errors = {
  content?: string[];
};

const props = defineProps<{
  tweetClient: TweetClient;
}>();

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
    await props.tweetClient.sendTweet(content.value);

    errors.value = {};

    showToast('ツイートしました。');

    content.value = '';

    props.tweetClient.refreshList({ resetPage: true });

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
</script>

<template>
  <div>
    <h3 class="app-h3">新規ツイート</h3>

    <form @submit.prevent="onSubmit">
      <textarea
        ref="textareaRef"
        rows="3"
        class="app-form-input"
        placeholder="What's happening?"
        name="content"
        v-model="content"
      />
      <FieldError :errors="errors" field="content" />

      <button type="submit" class="mt-2 app-btn-primary">送信</button>
    </form>
  </div>
</template>
