/** 文字色ボタンに表示する色の選択肢（label: ツールチップ用、value: カラーコード） */
export const COLORS = [
  { label: '赤', value: '#dc2626' },
  { label: '青', value: '#2563eb' },
  { label: '緑', value: '#16a34a' },
];

/** 見出しボタンに表示するレベル */
export const HEADING_LEVELS = [1, 2, 3, 4] as const;

/** ブロック種別のセレクトボックスの選択肢 */
export const BLOCK_OPTIONS = [
  ...HEADING_LEVELS.map((level) => ({
    label: `見出し${level}`,
    value: String(level),
  })),
  { label: '通常', value: 'paragraph' },
];
