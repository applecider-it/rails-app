import { Node, mergeAttributes } from '@tiptap/core';

declare module '@tiptap/core' {
  interface Commands<ReturnType> {
    columns: {
      insertColumns: () => ReturnType;
    };
  }
}

// 子: 1つのカラム
export const Column = Node.create({
  name: 'column',
  content: 'block+', // 中に段落・リスト・画像などを入れられる
  isolating: true, // Backspaceなどでカラムをまたいで結合されない

  parseHTML() {
    return [{ tag: 'div[data-type="column"]' }];
  },
  renderHTML({ HTMLAttributes }) {
    return [
      'div',
      mergeAttributes(HTMLAttributes, {
        'data-type': 'column',
        class: 'min-w-0 border border-dashed border-gray-300 p-2',
      }),
      0,
    ];
  },
});

// 親: カラムの入れ物
export const Columns = Node.create({
  name: 'columns',
  group: 'block',
  content: 'column{2}', // ちょうど2カラム（3カラムにしたければ column{3}）
  defining: true,

  parseHTML() {
    return [{ tag: 'div[data-type="columns"]' }];
  },
  renderHTML({ HTMLAttributes }) {
    return [
      'div',
      mergeAttributes(HTMLAttributes, {
        'data-type': 'columns',
        class: 'grid grid-cols-1 gap-4 sm:grid-cols-2',
      }),
      0,
    ];
  },

  addCommands() {
    return {
      // 2カラムブロックを挿入するコマンド
      insertColumns:
        () =>
        ({ commands }) =>
          commands.insertContent({
            type: 'columns',
            content: [
              { type: 'column', content: [{ type: 'paragraph' }] },
              { type: 'column', content: [{ type: 'paragraph' }] },
            ],
          }),
    };
  },
});
