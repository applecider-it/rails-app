/**
 * チャット画面のセットアップ
 */

import { createApp } from 'vue';

import ChatArea from './vue/ChatArea.vue';

type Props = {
  room: string;
};

const el = document.getElementById('chat-root');

if (el) {
  const all = JSON.parse(el.dataset.all as string) as Props;

  traceLog('all', all);

  createApp(ChatArea, {
    room: all.room,
  }).mount(el);
}
