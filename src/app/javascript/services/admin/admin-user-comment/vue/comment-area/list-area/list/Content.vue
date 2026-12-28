<script setup lang="ts">
import FieldError from '@/services/form/vue/FieldError.vue';

import { useComment } from '../../../../vue-hook/useComment.js';
import { Comment } from '../../../../types.js';

const props = defineProps<{
  commentCtrl: ReturnType<typeof useComment>;
  comment: Comment;
}>();

const { checkEdit } = props.commentCtrl.main;

const {
  onSubmit,
  content,
  errors,
  textareaRef,
  setUpdate,
  selectedId,
  cancelUpdate,
} = props.commentCtrl.update;
</script>

<template>
  <div v-if="selectedId !== comment.id">
    {{ comment.content }}
  </div>
  <div>
    <button
      v-if="selectedId !== comment.id && checkEdit(comment)"
      type="button"
      @click="setUpdate(comment)"
      class="mt-2 app-btn-primary"
    >
      更新
    </button>
    <form @submit.prevent="onSubmit" v-if="selectedId === comment.id">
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
