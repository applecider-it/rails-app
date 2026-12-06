import { ref, onBeforeUnmount } from 'vue';

import { HEADING_LEVELS } from '../../richtext-editor/parts';
import { addFileToEditor } from '../../richtext-editor/file';

import { useMain } from './useMain';

type Editor = ReturnType<typeof useMain>['editor'];

/**
 * 部品部分
 */
export function useParts(editor: Editor) {
  /** ファイルを選択して、画像ならそのまま挿入、それ以外はダウンロードリンクを挿入する */
  const addFile = async () => {
    addFileToEditor(editor);
  };

  /** カーソル位置のブロック種別（paragraph または 見出しレベル）を返す */
  const currentBlock = (): string => {
    for (const level of HEADING_LEVELS) {
      if (editor.value?.isActive('heading', { level })) return String(level);
    }
    return 'paragraph';
  };

  /** セレクトボックスの選択に応じて、見出し／通常の段落に変換する */
  const changeBlock = (value: string) => {
    const chain = editor.value?.chain().focus();
    if (value === 'paragraph') {
      chain.setParagraph().run();
    } else {
      chain.setHeading({ level: Number(value) as 2 | 3 | 4 }).run();
    }
  };

  // コンポーネント破棄時にエディタを破棄し、メモリリークを防ぐ
  onBeforeUnmount(() => {
    editor.value?.destroy();
  });

  return {
    addFile,
    currentBlock,
    changeBlock,
  };
}
