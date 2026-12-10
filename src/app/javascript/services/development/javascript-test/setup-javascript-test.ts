/**
 * Javascriptテストのセットアップ
 */

import { createApp } from 'vue';
import TestArea from './vue/TestArea.vue';

const el = document.getElementById('test-root');

import { FormData } from './types.js';

type Prop = {
  formData: FormData;
};

if (el) {
  const all = JSON.parse(el.dataset.all as string) as Prop;

  console.log('all', all);

  const app = createApp(TestArea, {
    formData: all.formData,
  });
  app.mount(el);
}
