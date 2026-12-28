<script setup lang="ts">
import { dateFormatByStr } from '@/services/data/date';
import { getCurrentUser } from '@/services/application/application';
import { User } from '@/services/application/types';

import Content from './list/Content.vue';

import { useTweet } from '../../../vue-hook/useTweet.js';
import { Tweet } from '../../../types.js';

const props = defineProps<{
  tweetCtrl: ReturnType<typeof useTweet>;
  tweets: Tweet[];
}>();

const currentUser = getCurrentUser() as User;

const { onDestroy } = props.tweetCtrl.destroy;
</script>

<template>
  <div class="space-y-7 mt-7">
    <div
      v-for="tweet in tweets"
      :key="tweet.id"
      class="border rounded-2xl p-6 border-emerald-200 shadow-lg"
    >
      <div class="text-gray-800 whitespace-pre-line">
        <Content :tweetCtrl="tweetCtrl" :tweet="tweet" />
      </div>

      <div class="text-gray-500 text-sm mt-4 text-right">
        by {{ tweet.user.name }} -
        {{ dateFormatByStr(tweet.created_at, 'time-long') }}
      </div>

      <div
        v-if="currentUser.id === tweet.user.id"
        class="mt-4 text-right"
      >
        <button
          class="app-btn-danger"
          @click="onDestroy(tweet.id)"
        >
          削除
        </button>
      </div>
    </div>
  </div>
</template>
