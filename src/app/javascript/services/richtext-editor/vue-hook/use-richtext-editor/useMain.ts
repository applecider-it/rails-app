import { ref, onBeforeUnmount, watch } from 'vue';

import { createEditor, getEditorHtml } from '../../richtext-editor/editor';

/**
 * メイン部分
 */
export function useMain(initialValue: string, onChange: (val: string) => void) {
  /** true のとき、エディタではなくHTMLのtextareaを表示する */
  const isCodeView = ref(false);

  /** textareaの値（作業用で実態ではない） */
  const textareaContent = ref('');

  // TipTapエディタの初期化
  const editor = createEditor(initialValue, async (html) => {
    onChange(html);
  });

  /** エディタ表示とtextarea表示を切り替える。 */
  const toggleView = async () => {
    if (!editor.value) return;

    if (isCodeView.value) {
      // textareaからエディタに切り替わるとき

      // エディタに反映する。
      editor.value.commands.setContent(textareaContent.value);
    } else {
      // エディタからtextareaに切り替わるとき

      // textareaに反映する。
      const html = await getEditorHtml(editor.value);
      textareaContent.value = html;
    }

    isCodeView.value = !isCodeView.value;
  };

  // textareaの値が変わるたびの処理
  watch(textareaContent, (html) => {
    // エディタに反映する。
    editor.value.commands.setContent(html);
  });

  onBeforeUnmount(() => {
    editor.value?.destroy();
  });

  return {
    editor,
    isCodeView,
    textareaContent,
    toggleView,
  };
}
