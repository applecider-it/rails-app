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
        style: [
          'min-width: 0',
          'border: 1px dashed #d1d5db',
          'padding: 0.5rem',
        ].join('; '),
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
        style: [
          'display: grid',
          'grid-template-columns: repeat(2, minmax(0, 1fr))',
          'gap: 1rem',
        ].join('; '),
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
