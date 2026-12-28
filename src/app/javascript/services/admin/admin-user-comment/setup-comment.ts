/**
 * 管理者コメントのセットアップ
 */

import { createApp } from 'vue';
import CommentArea from './vue/CommentArea.vue';

type Props = {
  target_id: string;
};

const el = document.getElementById('comment-root');

if (el) {
  const all = JSON.parse(el.dataset.all as string) as Props;

  traceLog('all', all);

  createApp(CommentArea, { target_id: all.target_id }).mount(el);
}
