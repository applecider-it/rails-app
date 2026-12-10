import { createApp } from 'vue';
import RichtextEditor from './vue/RichtextEditor.vue';

/** リッチテキストエディターのセットアップ */
export const setupRichtextEditor = (
  el: HTMLElement,
  val: string,
  callback: (val: string) => void,
  heightClass: string | null = null,
) => {
  const app = createApp(RichtextEditor, {
    initialValue: val,
    callback: (val: string) => {
      callback(val);
    },
    heightClass,
  });
  app.mount(el);
};
