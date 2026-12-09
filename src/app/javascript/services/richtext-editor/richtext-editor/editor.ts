import { useEditor, Editor } from '@tiptap/vue-3';
import StarterKit from '@tiptap/starter-kit';
import { TextStyle, Color } from '@tiptap/extension-text-style';
import TextAlign from '@tiptap/extension-text-align';
import { getHTMLFromFragment } from '@tiptap/core';
import { TextSelection } from '@tiptap/pm/state';

import { formatHtml } from '@/services/data/html';

import { CustomImage } from './extensions/CustomImage';
import { Columns, Column } from './extensions/Columns';

// 通常の文章に出てこない私用領域の文字をマーカーにする
const START = '\uE000';
const END = '\uE001';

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

/** 選択範囲の位置つきで、整形済みHTMLを返す */
export async function getEditorHtmlWithSelection(editor: Editor) {
  // エディターの現在の状態を取得
  const { state } = editor;

  // 選択範囲の開始位置と終了位置（ProseMirror 独自の位置）を取得
  const { from, to } = state.selection;

  //console.log({ from, to });

  // 選択の両端が「テキストを置ける場所（段落など）」かどうか。
  // 画像のノード選択や全選択だと、両端が doc 直下になり false になる。
  const canPutMarker =
    state.doc.resolve(from).parent.inlineContent &&
    state.doc.resolve(to).parent.inlineContent;

  // マーカーを入れられないときは、選択位置なしの通常のHTMLを返す。
  // （無理に入れると、マーカーを包む空の <p> が文書に残ってしまう）
  if (!canPutMarker) {
    return {
      html: await getEditorHtml(editor),
      selectionStart: 0,
      selectionEnd: 0,
    };
  }

  try {
    // 選択範囲の前後にマーカー文字を差し込んだ「仮の文書」を作る。
    // 後ろ(to)→前(from)の順に挿入するのがポイント。
    // 先に前へ挿入すると、後ろの位置が1つずれてしまうため。
    // tr は変更の組み立て用で、ここでは画面上のエディターは変更されない。
    //
    // state.tr は、state.tr と書くたびに「現在の state を起点にした、空のトランザクション」を新しく作ります
    // （実体は getter で、state.tr が内部で new Transaction(state) をしています）。
    // そのため、用意済みの場所を使い回しているわけではありません。
    //
    // 通常の流れだと、state.tr で作る → 変更を追加 → dispatch で送る → 新しい state に置き換わる
    // ですが、ここでは、dispatchせずに使い捨てることで、エディターへの影響が出ません。
    const tr = state.tr.insertText(END, to).insertText(START, from);

    const html = getHTMLFromFragment(tr.doc.content, editor.schema);

    // マーカーを入れたまま整形する（整形でずれた分も含めて位置が取れる）
    const formatted = await formatHtml(html);

    const start = formatted.indexOf(START);
    const end = formatted.indexOf(END);
    if (start === -1 || end === -1) throw new Error('marker lost');

    return {
      html: formatted.replace(START, '').replace(END, ''),
      selectionStart: start,
      selectionEnd: end - 1, // START を消した分だけ前にずれる
    };
  } catch {
    // 画像などのノード選択でテキストを挿入できない場合のフォールバック
    return {
      html: await getEditorHtml(editor),
      selectionStart: 0,
      selectionEnd: 0,
    };
  }
}

/** エディターからフォーマットされたHTMLを返す */
async function getEditorHtml(editor: Editor) {
  const html = await formatHtml(editor.getHTML());

  return html;
}

/** HTMLタグの内側（<p style="..."> の途中など）に位置があるときは、タグの外に逃がす */
const snapOutOfTag = (html: string, pos: number, side: 'before' | 'after') => {
  const lt = html.lastIndexOf('<', pos - 1);
  const gt = html.lastIndexOf('>', pos - 1);
  if (lt > gt) {
    // タグの途中にいる
    return side === 'before' ? lt : html.indexOf('>', pos) + 1;
  }
  return pos;
};

/** HTMLをエディターに読み込み、textarea上の選択位置をエディター上で復元する */
export function setContentWithSelection(
  editor: Editor,
  html: string,
  selectionStart: number,
  selectionEnd: number,
) {
  // 開始はタグの手前、終了はタグの後ろに寄せる
  const start = snapOutOfTag(html, selectionStart, 'before');
  const end = snapOutOfTag(html, selectionEnd, 'after');

  // 選択範囲の前後にマーカーを差し込んだHTMLを作る
  const withMarker =
    html.slice(0, start) +
    START +
    html.slice(start, end) +
    END +
    html.slice(end);

  // マーカーつきの内容をエディターに読み込む
  editor.commands.setContent(withMarker);

  // 文書の中からマーカーの位置（ProseMirror の位置）を探す
  let startPos = -1;
  let endPos = -1;
  editor.state.doc.descendants((node, pos) => {
    if (!node.isText || !node.text) return;
    const s = node.text.indexOf(START);
    if (s !== -1) startPos = pos + s;
    const e = node.text.indexOf(END);
    if (e !== -1) endPos = pos + e;
  });

  // マーカーが見つからなかったとき（属性の中に入った等）は、そのままにする
  if (startPos === -1 || endPos === -1) {
    editor.commands.setContent(html);
    return;
  }

  // マーカーを消して、選択を復元する。
  // 後ろ→前の順に消すと、位置がずれない。
  const tr = editor.state.tr
    .delete(endPos, endPos + 1)
    .delete(startPos, startPos + 1);

  // START を消した分だけ END は前にずれるが、
  // 後ろから消しているので endPos - 1 が正しい終了位置になる
  tr.setSelection(TextSelection.create(tr.doc, startPos, endPos - 1));
  tr.scrollIntoView(); // 選択位置が見える位置までスクロール

  editor.view.dispatch(tr);
}
