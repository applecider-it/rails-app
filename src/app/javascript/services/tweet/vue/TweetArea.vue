<script setup lang="ts">
import TweetNew from './tweet-area/TweetNew.vue';
import TweetList from './tweet-area/TweetList.vue';
import type TweetClient from '../TweetClient';

const props = defineProps<{
  tweetClient: TweetClient;
}>();
</script>

<template>
  <div>
    <h2 class="app-h2">ツイート</h2>

    <TweetNew :tweetClient="tweetClient" />

    <TweetList :tweetClient="tweetClient" class="mt-10" />
  </div>
</template>
