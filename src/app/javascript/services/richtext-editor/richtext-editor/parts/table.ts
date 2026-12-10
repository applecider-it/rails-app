import { findParentNode, Editor } from '@tiptap/core';

/** カーソルがあるテーブルだけ、幅をリセット */
export async function resetCurrentTableWidths(editor: Editor | undefined) {
  if (!editor) return;
  const { state, view } = editor;

  // findParentNodeは、「いまの選択位置から親を辿っていき、条件に合う最初のノードを探す」ユーティリティ
  // findParentNode(条件関数)(探索の起点)
  const table = findParentNode((n) => n.type.name === 'table')(state.selection);
  if (!table) return;

  const tr = state.tr;

  // descendantsで、そのノードの中にあるすべての子孫ノードを、深さ優先で順番に走査する
  table.node.descendants((node, offset) => {
    if (
      (node.type.name === 'tableCell' || node.type.name === 'tableHeader') &&
      node.attrs.colwidth
    ) {
      // setNodeMarkupで、ノードの種類や属性を、中身はそのままに書き換える
      tr.setNodeMarkup(
        table.start + offset, // 書き換えたいノードの開始位置(table の中身は table.start 基準)
        undefined, // undefined なら今のタイプのまま
        {
          ...node.attrs,
          colwidth: null,
        },
      );
    }
  });

  // 「文書そのもの」に対する変更がない場合は終了
  if (!tr.docChanged) return;

  view.dispatch(tr);

  // NodeView が <col> の width を消し損ねるため、DOM側を直接クリアする
  // これをしないと、データだけ変更されてエディタが変更されない
  const tableDom = view.nodeDOM(table.pos) as HTMLElement | null;
  const root = tableDom?.matches('table')
    ? tableDom
    : tableDom?.querySelector('table');

  root?.querySelectorAll<HTMLElement>('colgroup col').forEach((col) => {
    col.style.removeProperty('width');
  });
}
