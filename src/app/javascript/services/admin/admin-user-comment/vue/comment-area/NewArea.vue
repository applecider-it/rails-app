<script setup lang="ts">
import FieldError from '@/services/form/vue/FieldError.vue';

import { useComment } from '../../vue-hook/useComment.js';

const props = defineProps<{
  commentCtrl: ReturnType<typeof useComment>;
}>();

const { onSubmit, content, errors, textareaRef } = props.commentCtrl.newCtrl;
</script>

<template>
  <div>
    <h3 class="app-admin-h3">新規コメント</h3>

    <form @submit.prevent="onSubmit">
      <textarea
        ref="textareaRef"
        rows="3"
        class="app-form-input"
        name="content"
        v-model="content"
      />
      <FieldError :errors="errors" field="content" />

      <button type="submit" class="mt-2 app-btn-primary">送信</button>
    </form>
  </div>
</template>
