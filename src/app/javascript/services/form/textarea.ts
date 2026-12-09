/** textarea の選択開始位置が見える位置までスクロールする */
export function scrollTextareaToSelection(el: HTMLTextAreaElement) {
  const style = getComputedStyle(el);
  const lineHeight =
    parseFloat(style.lineHeight) || parseFloat(style.fontSize) * 1.2;

  // 選択開始位置までの行数（折り返しは含まない）
  const lineCount = el.value.slice(0, el.selectionStart).split('\n').length - 1;

  // 選択行を表示領域の中央あたりに置く
  const top = lineCount * lineHeight - el.clientHeight / 2;
  el.scrollTop = Math.max(0, top);
}
