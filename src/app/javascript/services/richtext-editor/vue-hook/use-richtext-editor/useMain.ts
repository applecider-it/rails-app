import { ref, onBeforeUnmount, watch } from 'vue';
import { useEditor } from '@tiptap/vue-3';
import StarterKit from '@tiptap/starter-kit';
import { TextStyle, Color } from '@tiptap/extension-text-style';
import TextAlign from '@tiptap/extension-text-align';

import { formatHtml } from '@/services/data/html';

import { CustomImage } from '../../richtext-editor/extensions/CustomImage';
import { Columns, Column } from '../../richtext-editor/extensions/Columns';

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
  const editor = useEditor({
    content: htmlContent.value,
    // StarterKit: 基本機能（太字・斜体・リストなど）
    // CustomImage: style属性を保持できる画像
    // TextStyle + Color: 文字色の変更
    extensions: [
      StarterKit,
      CustomImage,
      TextStyle,
      Color,
      Columns,
      Column,
      TextAlign.configure({
        types: ['heading', 'paragraph'],
        alignments: ['left', 'center', 'right', 'justify'],
      }),
    ],
    // エディタで編集されるたびに、整形したHTMLを htmlContent に反映する
    onUpdate: async ({ editor }) => {
      htmlContent.value = await formatHtml(editor.getHTML());
    },
  });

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
