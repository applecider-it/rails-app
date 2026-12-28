import { createApp } from 'vue';
import CommentArea from './vue/CommentArea.vue';

/** 管理者コメントのセットアップ */
export function setupAdminUserComments(el: HTMLElement, target_id: string) {
  traceLog('setupAdminUserComments', { target_id });

  createApp(CommentArea, { target_id }).mount(el);
}
