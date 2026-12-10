<script setup lang="ts">
import { computed } from 'vue';

import FieldError from '@/services/form/vue/FieldError.vue';

import { useTweet } from '../../vue-hook/useTweet.js';

const props = defineProps<{
  tweet: ReturnType<typeof useTweet>;
}>();

const newCtrl = computed(() => {
  return props.tweet.newCtrl;
});

// ref用に展開
const { textareaRef } = props.tweet.newCtrl;
</script>

<template>
  <div>
    <h3 class="app-h3">新規ツイート</h3>

    <form @submit.prevent="newCtrl.onSubmit">
      <textarea
        ref="textareaRef"
        rows="3"
        class="app-form-input"
        placeholder="What's happening?"
        name="content"
        v-model="newCtrl.content.value"
      />
      <FieldError :errors="newCtrl.errors.value" field="content" />

      <button type="submit" class="mt-2 app-btn-primary">送信</button>
    </form>
  </div>
</template>
