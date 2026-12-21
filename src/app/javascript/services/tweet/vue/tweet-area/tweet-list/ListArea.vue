<script setup lang="ts">
import { stripTimezone, dateFormat } from '@/services/data/date';
import { getCurrentUser } from '@/services/application/application';
import { User } from '@/services/application/types';

import ContentArea from './list-area/ContentArea.vue';

import { useTweet } from '../../../vue-hook/useTweet.js';
import { TweetContainer } from '../../../types.js';

const props = defineProps<{
  tweetCtrl: ReturnType<typeof useTweet>;
  tweetContainers: TweetContainer[];
}>();

const currentUser = getCurrentUser() as User;

const { onDestroy } = props.tweetCtrl.destroy;
</script>

<template>
  <div class="space-y-7 mt-7">
    <div
      v-for="tweetContainer in tweetContainers"
      :key="tweetContainer.tweet.id"
      class="border rounded-2xl p-6 border-emerald-200 shadow-lg"
    >
      <div class="text-gray-800 whitespace-pre-line">
        <ContentArea :tweetCtrl="tweetCtrl" :tweet="tweetContainer.tweet" />
      </div>

      <div class="text-gray-500 text-sm mt-4 text-right">
        by {{ tweetContainer.tweet.user.name }} -
        {{
          dateFormat(
            new Date(stripTimezone(tweetContainer.tweet.created_at)),
            'full',
          )
        }}
      </div>

      <div
        v-if="currentUser.id === tweetContainer.tweet.user.id"
        class="mt-4 text-right"
      >
        <button
          class="app-btn-danger"
          @click="onDestroy(tweetContainer.tweet.id)"
        >
          削除
        </button>
      </div>
    </div>
  </div>
</template>
