import { createApp } from 'vue';
import RichtextEditor from './vue/RichtextEditor.vue';

/** リッチテキストエディターのセットアップ */
export const setupRichtextEditor = (
  el: HTMLElement,
  val: string,
  callback: (val: string) => void,
) => {
  const app = createApp(RichtextEditor, {
    initialValue: val,
    callback: (val: string) => {
      callback(val);
    },
  });
  app.mount(el);
};
