import { ref, onBeforeUnmount, watch, nextTick } from 'vue';

import { scrollTextareaToSelection } from '@/services/form/textarea';

import { createEditor } from '../../richtext-editor/editor';

import {
  getEditorHtmlWithSelection,
  setContentWithSelection,
} from '../../richtext-editor/textarea';

/**
 * メイン部分
 */
export function useMain(initialValue: string, onChange: (val: string) => void) {
  /** true のとき、エディタではなくHTMLのtextareaを表示する */
  const isCodeView = ref(false);

  /** textareaの値（作業用で実態ではない） */
  const textareaContent = ref('');

  /** textarea要素への参照（テンプレートで ref="textareaRef" を付ける） */
  const textareaRef = ref<HTMLTextAreaElement | null>(null);

  // TipTapエディタの初期化
  const editor = createEditor(initialValue, async (html) => {
    onChange(html);
  });

  /** エディタ表示とtextarea表示を切り替える。 */
  const toggleView = async () => {
    if (!editor.value) return;

    if (isCodeView.value) {
      // textarea → エディター

      const el = textareaRef.value;
      const start = el?.selectionStart ?? 0;
      const end = el?.selectionEnd ?? 0;

      isCodeView.value = false;

      // エディターが表示されてから操作する
      await nextTick();

      setContentWithSelection(editor.value, textareaContent.value, start, end);
      editor.value.commands.focus();
    } else {
      // エディタ → textarea

      const { html, selectionStart, selectionEnd } =
        await getEditorHtmlWithSelection(editor.value);

      textareaContent.value = html;
      isCodeView.value = true;

      // v-if で出し入れしている場合、描画されるまで待たないと ref が空
      await nextTick();

      const el = textareaRef.value;
      if (!el) return;

      // { preventScroll: true }がないと、「長文」＋「開いた直後」の条件で、画面がスクロールしてしまう。
      el.focus({ preventScroll: true });
      el.setSelectionRange(selectionStart, selectionEnd);
      scrollTextareaToSelection(el);
    }
  };

  // textareaの値が変わるたびの処理
  watch(textareaContent, (html) => {
    // エディタに反映する。
    editor.value?.commands.setContent(html);
  });

  onBeforeUnmount(() => {
    editor.value?.destroy();
  });

  return {
    editor,
    isCodeView,
    textareaContent,
    toggleView,
    textareaRef,
  };
}
