import { useEditor, Editor } from '@tiptap/vue-3';
import StarterKit from '@tiptap/starter-kit';
import { TextStyle, Color } from '@tiptap/extension-text-style';
import TextAlign from '@tiptap/extension-text-align';

import { Table } from '@tiptap/extension-table';
import { TableRow } from '@tiptap/extension-table-row';
import { TableHeader } from '@tiptap/extension-table-header';
import { TableCell } from '@tiptap/extension-table-cell';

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
    autofocus: true, // 起動時にフォーカスにしないと、画像クリックしたときに、スクロールする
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
      Table.configure({
        resizable: true, // 列幅のリサイズを使う場合
      }),
      TableRow,
      TableHeader,
      TableCell,
    ],
    // エディタで編集されたときの処理
    onUpdate: async ({ editor }) => {
      const html = await getEditorHtml(editor as Editor);

      traceLog('onUpdate', html);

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
