/**
 * Javascriptテストのセットアップ
 */

import { createApp } from 'vue';
import TestArea from './vue/TestArea.vue';

const el = document.getElementById('test-root');

if (el) {
  const all = JSON.parse(el.dataset.all as string) ;

  console.log('all', all);

  const app = createApp(TestArea, {});
  app.mount(el);
}
