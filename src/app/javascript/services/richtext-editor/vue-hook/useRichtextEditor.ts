import { useMain } from './use-richtext-editor/useMain';
import { useParts } from './use-richtext-editor/useParts';

/**
 * TipTapエディタのロジックをまとめたcomposable。
 * エディタの初期化、WYSIWYG／HTMLコード表示の切り替え、
 * 画像挿入・文字色変更などの操作を提供する。
 *
 * @param initialValue エディタの初期HTML
 * @param onChange     HTMLが変更されるたびに呼ばれるコールバック
 */
export function useRichtextEditor(
  initialValue: string,
  onChange: (val: string) => void,
) {
  const { editor, isCodeView, htmlContent, toggleView } = useMain(
    initialValue,
    onChange,
  );
  const { addFile, currentBlock, changeBlock } = useParts(editor);

  return {
    editor,
    isCodeView,
    htmlContent,
    toggleView,
    addFile,
    currentBlock,
    changeBlock,
  };
}
