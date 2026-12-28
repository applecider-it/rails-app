<script setup lang="ts">
import FieldError from '@/services/form/vue/FieldError.vue';

import { useTweet } from '../../../../vue-hook/useTweet.js';
import { Tweet } from '../../../../types.js';

const props = defineProps<{
  tweetCtrl: ReturnType<typeof useTweet>;
  tweet: Tweet;
}>();

const { checkEdit } = props.tweetCtrl.main;

const {
  onSubmit,
  content,
  errors,
  textareaRef,
  setUpdate,
  selectedId,
  cancelUpdate,
} = props.tweetCtrl.update;
</script>

<template>
  <div v-if="selectedId !== tweet.id">
    {{ tweet.content }}
  </div>
  <div>
    <button
      v-if="selectedId !== tweet.id && checkEdit(tweet)"
      type="button"
      @click="setUpdate(tweet)"
      class="mt-2 app-btn-primary"
    >
      更新
    </button>
    <form @submit.prevent="onSubmit" v-if="selectedId === tweet.id">
      <textarea
        ref="textareaRef"
        rows="3"
        class="app-form-input"
        placeholder="What's happening?"
        name="content"
        v-model="content"
      />
      <FieldError :errors="errors" field="content" />

      <div class="mt-4 text-right">
        <button type="button" @click="cancelUpdate" class="app-btn-secondary">
          キャンセル
        </button>
        <button type="submit" class="ml-2 app-btn-primary">更新</button>
      </div>
    </form>
  </div>
</template>
