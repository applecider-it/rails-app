import { useRichtextEditor } from '../../vue-hook/useRichtextEditor';

type Editor = ReturnType<typeof useRichtextEditor>['editor'];

/** 見出しボタンに表示するレベル */
const HEADING_LEVELS = [1, 2, 3, 4] as const;

/** ブロック種別のセレクトボックスの選択肢 */
export const BLOCK_OPTIONS = [
  ...HEADING_LEVELS.map((level) => ({
    label: `見出し${level}`,
    value: String(level),
  })),
  { label: '通常', value: 'paragraph' },
];

/** カーソル位置のブロック種別（paragraph または 見出しレベル）を返す */
export const currentBlock = (editor: Editor): string => {
  for (const level of HEADING_LEVELS) {
    if (editor.value?.isActive('heading', { level })) return String(level);
  }
  return 'paragraph';
};

/** セレクトボックスの選択に応じて、見出し／通常の段落に変換する */
export const changeBlock = (editor: Editor, value: string) => {
  const chain = editor.value?.chain().focus();
  if (!chain) return;

  if (value === 'paragraph') {
    chain.setParagraph().run();
  } else {
    chain.setHeading({ level: Number(value) as 2 | 3 | 4 }).run();
  }
};
