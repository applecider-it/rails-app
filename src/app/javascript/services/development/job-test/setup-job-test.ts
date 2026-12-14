/**
 * Javascriptテストのセットアップ
 */

import { createApp } from 'vue';
import JobArea from './vue/JobArea.vue';

const el = document.getElementById('test-root');

if (el) {
  const all = JSON.parse(el.dataset.all as string);

  console.log('all', all);

  const app = createApp(JobArea, {});
  app.mount(el);
}
