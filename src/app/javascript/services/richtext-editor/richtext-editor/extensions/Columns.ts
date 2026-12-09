import { Node, mergeAttributes } from '@tiptap/core';

declare module '@tiptap/core' {
  interface Commands<ReturnType> {
    columns: {
      insertColumns: (count?: 2 | 3) => ReturnType;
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

// Tailwindは動的にクラス名を組み立てると検出されないので、完全な文字列で持つ
const GRID_CLASSES: Record<number, string> = {
  2: 'grid grid-cols-1 gap-4 sm:grid-cols-2',
  3: 'grid grid-cols-1 gap-4 sm:grid-cols-3',
};

// 親: カラムの入れ物
export const Columns = Node.create({
  name: 'columns',
  group: 'block',
  content: 'column{2,3}', // 2〜3カラム
  defining: true,

  addAttributes() {
    return {
      count: {
        default: 2,
        // HTMLから復元するときは data-count を読む
        parseHTML: (element) => Number(element.getAttribute('data-count')) || 2,
        renderHTML: (attributes) => ({ 'data-count': attributes.count }),
      },
    };
  },

  parseHTML() {
    return [{ tag: 'div[data-type="columns"]' }];
  },
  renderHTML({ node, HTMLAttributes }) {
    const count = node.childCount; // 実際の子の数を信頼する
    return [
      'div',
      mergeAttributes(HTMLAttributes, {
        'data-type': 'columns',
        class: GRID_CLASSES[count] ?? GRID_CLASSES[2],
      }),
      0,
    ];
  },

  addCommands() {
    return {
      insertColumns:
        (count = 2) =>
        ({ commands }) =>
          commands.insertContent({
            type: 'columns',
            attrs: { count },
            content: Array.from({ length: count }, () => ({
              type: 'column',
              content: [{ type: 'paragraph' }],
            })),
          }),
    };
  },
});
