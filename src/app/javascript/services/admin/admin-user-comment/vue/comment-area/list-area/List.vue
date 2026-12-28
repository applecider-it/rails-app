<script setup lang="ts">
import { dateFormatByStr } from '@/services/data/date';
import { getCurrentAdminUser } from '@/services/admin/application/application';
import { AdminUser } from '@/services/admin/application/types';

import Content from './list/Content.vue';

import { useComment } from '../../../vue-hook/useComment.js';
import { Comment } from '../../../types.js';

const props = defineProps<{
  commentCtrl: ReturnType<typeof useComment>;
  comments: Comment[];
}>();

const currentAdminUser = getCurrentAdminUser() as AdminUser;

const { onDestroy } = props.commentCtrl.destroy;
</script>

<template>
  <div class="space-y-3 mt-7 text-sm">
    <div v-for="comment in comments" :key="comment.id" class="border p-4">
      <div class="whitespace-pre-line">
        <Content :commentCtrl="commentCtrl" :comment="comment" />
      </div>

      <div class="mt-4 flex items-center gap-5">
        <div>作成者: {{ comment.admin_user.name }}</div>
        <div>
          日時:
          {{ dateFormatByStr(comment.created_at, 'time-long') }}
        </div>
        <div>
          <div
            v-if="currentAdminUser.id === comment.admin_user.id"
            class="text-right"
          >
            <button class="app-btn-secondary" @click="onDestroy(comment.id)">
              削除
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
