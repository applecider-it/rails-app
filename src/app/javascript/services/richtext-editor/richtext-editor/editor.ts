import { useEditor, Editor } from '@tiptap/vue-3';
import StarterKit from '@tiptap/starter-kit';
import { TextStyle, Color } from '@tiptap/extension-text-style';
import TextAlign from '@tiptap/extension-text-align';

import { formatHtml } from '@/services/data/html';

import { CustomImage } from './extensions/CustomImage';
import { Columns, Column } from './extensions/Columns';

/**
 * TipTapエディターHook生成
 */
export function createEditor(
  initialValue: string,
  onChange: (val: string) => void,
) {
  const editor = useEditor({
    content: initialValue,
    extensions: [
      StarterKit, // 基本機能（太字・斜体・リストなど）
      CustomImage, // style属性を保持できる画像
      TextStyle, // TextStyle + Color: 文字色の変更
      Color,
      Columns, // Columns + Column: 分割
      Column,
      TextAlign.configure({
        types: ['heading', 'paragraph'],
        alignments: ['left', 'center', 'right', 'justify'],
      }), // テキストの場所の変更
    ],
    // エディタで編集されたときの処理
    onUpdate: async ({ editor }) => {
      const html = await getEditorHtml(editor as Editor);
      onChange(html);
    },
  });

  return editor;
}

/** エディターからフォーマットされたHTMLを返す */
export async function getEditorHtml(editor: Editor) {
  const html = await formatHtml(editor.getHTML());

  return html;
}
