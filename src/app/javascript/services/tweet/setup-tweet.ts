/**
 * ツイート画面のセットアップ
 */

import { createApp } from 'vue';
import TweetArea from './vue/TweetArea.vue';

type Props = {};

const el = document.getElementById('tweet-root');

if (el) {
  const all = JSON.parse(el.dataset.all as string) as Props;

  console.log(all);

  createApp(TweetArea, {}).mount(el);
}
