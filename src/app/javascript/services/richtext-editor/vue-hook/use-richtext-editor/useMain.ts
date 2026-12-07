import { ref, onBeforeUnmount, watch } from 'vue';

import { formatHtml } from '@/services/data/html';

import { createEditor } from '../../richtext-editor/editor';

/**
 * メイン部分
 */
export function useMain(initialValue: string, onChange: (val: string) => void) {
  /** true のとき、エディタではなくHTMLのtextareaを表示する */
  const isCodeView = ref(false);

  /** 常に最新のHTML。エディタとtextareaの両方がこれを参照・更新する */
  const htmlContent = ref(initialValue);

  // HTMLが変わるたびに、親へ最新の値を通知する
  watch(htmlContent, (html) => onChange(html));

  // TipTapエディタの初期化
  const editor = createEditor(
    htmlContent.value,
    // エディタで編集されるたびに、整形したHTMLを htmlContent に反映する
    async (val) => {
      htmlContent.value = await formatHtml(val);
    },
  );

  /**
   * エディタ表示とHTMLコード表示を切り替える。
   */
  const toggleView = () => {
    // コード表示からエディタに戻るときは、textareaで編集した内容をエディタに反映する。
    if (isCodeView.value && editor.value) {
      editor.value.commands.setContent(htmlContent.value);
    }

    isCodeView.value = !isCodeView.value;
  };

  // コンポーネント破棄時にエディタを破棄し、メモリリークを防ぐ
  onBeforeUnmount(() => {
    editor.value?.destroy();
  });

  return {
    editor,
    isCodeView,
    htmlContent,
    toggleView,
  };
}
