import { useMain } from './use-richtext-editor/useMain';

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
  const { editor, isCodeView, textareaContent, toggleView,textareaRef } = useMain(
    initialValue,
    onChange,
  );

  return {
    editor,
    isCodeView,
    textareaContent,
    toggleView,
    textareaRef,
  };
}
