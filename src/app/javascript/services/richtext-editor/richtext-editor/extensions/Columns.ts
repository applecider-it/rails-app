import { Node, mergeAttributes, SingleCommands } from '@tiptap/core';

/**
 * カラムレイアウト
 *
 * 構造のイメージ:
 *   columns            ← このノード（2〜3個の column を子に持つ）
 *     ├─ column
 *     ├─ column
 *     └─ column        ← 3カラムの場合のみ
 */

/** CSSクラス */
const GRID_CLASSES: Record<number, string> = {
  2: 'app-typography-richtexteditor-columns-2',
  3: 'app-typography-richtexteditor-columns-3',
};

/**
 * 親ノード: カラムレイアウトの入れ物
 */
export const Columns = Node.create({
  // ノード名
  name: 'columns',

  // このノードが属するグループ。
  // 'block' にすると段落や見出しと同じ「ブロック要素」として扱われる
  group: 'block',

  // このノードが持てる子ノードの定義。
  content: 'column{2,3}', // 2〜3カラム

  // true にすると、このノード境界が「定義的」なものとして扱われる。
  // 具体的には、貼り付けや置換、ノード内容を全削除したときなどに、
  // columns というラッパー自体が勝手に剥がされたり
  // 別の構造に置き換わったりするのを防ぐ
  defining: true,

  /**
   * ノードに持たせる属性（attrs）の定義
   * ここで宣言した属性が node.attrs.xxx で参照できる
   */
  addAttributes() {
    return {
      count: {
        // 属性が未指定のときの初期値（デフォルトは2カラム）
        default: 2,

        // HTML → エディタ内部状態への変換（読み込み・貼り付け時）。
        // data-count 属性から値を復元する。
        parseHTML: (element) => Number(element.getAttribute('data-count')) || 2,

        // エディタ内部状態 → HTML への変換（書き出し時）。
        // count の値を data-count 属性として出力する。
        // ここで返したオブジェクトが、下の renderHTML の
        // HTMLAttributes にマージされて渡ってくる
        renderHTML: (attributes) => ({ 'data-count': attributes.count }),
      },
    };
  },

  /** HTML → ノードの変換ルール（パース側） */
  parseHTML() {
    // <div data-type="columns"> を columns ノードとして解釈する。
    // data-type を目印にして、普通の <div> と区別している
    return [{ tag: 'div[data-type="columns"]' }];
  },

  /**
   * ノード → HTML の変換ルール（レンダリング側）
   *
   * @param node            現在のノード（子の数などを参照できる）
   * @param HTMLAttributes  addAttributes の renderHTML 結果などを
   *                        まとめた属性オブジェクト（例: { 'data-count': 2 }）
   */
  renderHTML({ node, HTMLAttributes }) {
    // HTMLAttributes['data-count'] ではなく、実際の子ノード数を使う。
    const count = node.childCount; // 実際の子の数を信頼する

    return [
      // タグ名
      'div',
      // 属性をマージ
      mergeAttributes(HTMLAttributes, {
        'data-type': 'columns',
        class: GRID_CLASSES[count] ?? GRID_CLASSES[2],
      }),
      // 0 は「ここに内容を描画する」という意味
      0,
    ];
  },

  /**
   * エディタに追加するコマンド
   * 使い方: editor.commands.insertColumns(3)
   *         editor.chain().focus().insertColumns(2).run()
   */
  addCommands() {
    return {
      insertColumns:
        // 外側の関数: コマンド呼び出し時の引数を受け取る（デフォルトは2）
        (count = 2) =>
          // 内側の関数: Tiptapがコマンド実行時に呼ぶ。
          ({ commands }) =>
            insertColumns(commands, count),
    };
  },
});

/** カラムセット追加 */
const insertColumns = (commands: SingleCommands, count: number) => {
  return commands.insertContent({
    type: 'columns',
    attrs: { count },
    content: Array.from({ length: count }, () => ({
      type: 'column',
      content: [{ type: 'paragraph' }],
    })),
  });
};

/**
 * 子ノード: 1つのカラム
 *
 * 親の group が 'block' なのに対し、こちらは group を指定していない。
 * そのため「ドキュメント直下には置けず、columns の中でのみ使える」ノードになる
 * （親側の content: 'column{2,3}' からのみ参照される）
 */
export const Column = Node.create({
  // ノード名
  name: 'column',

  // このカラムの中に入れられるノードの定義。
  // 'block+' は「ブロック要素が1個以上」の意味。
  // 段落・見出し・リスト・画像など group: 'block' のノードを自由に入れられる。
  // 「+」なので空のカラムにはならず、中身を全部消しても
  // ProseMirrorが空の段落を自動補完して最低1個は残る
  content: 'block+',

  // true にすると、このノードの境界が「壁」として扱われる。
  // 具体的には Backspace / Delete や join（結合）系の操作が
  // カラムの境界をまたがなくなる。
  // 例: カラム2の先頭でBackspaceを押しても、カラム1の末尾の段落と
  //     結合されず、カラム構造が壊れない
  isolating: true,

  /** HTML → ノードの変換ルール（パース側） */
  parseHTML() {
    // <div data-type="column"> を column ノードとして解釈する。
    // data-type を目印にして、普通の <div> と区別している
    return [{ tag: 'div[data-type="column"]' }];
  },

  /** ノード → HTML の変換ルール（レンダリング側） */
  renderHTML({ HTMLAttributes }) {
    return [
      // タグ名
      'div',
      // 属性をマージ
      mergeAttributes(HTMLAttributes, {
        'data-type': 'column',
        class: 'app-typography-richtexteditor-column',
      }),
      // 0 は「ここに内容を描画する」という意味
      0,
    ];
  },
});
