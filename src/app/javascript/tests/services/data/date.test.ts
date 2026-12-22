import { test, expect } from 'vitest';
import {
  dateFormat,
  DateFormatType,
  stripTimezone,
} from '@/services/data/date';

test('日付フォーマットができること', () => {
  const list: [str: string, type: DateFormatType, expected: string | RegExp][] =
    [
      // タイムゾーンは実行環境で変わるので、値は検査しない
      [
        '2026-1-2 3:4:5',
        'time-default',
        /^2026年01月02日\(金\) 03時04分05秒.*$/,
      ],
      ['2026-1-2 3:4:5', 'time-long', '2026/01/02 03:04'],
      ['2026-1-2 3:4:5', 'date-long', '2026/01/02(金)'],
    ] as const;

  for (const [str, type, expected] of list) {
    const result = dateFormat(new Date(str), type);

    if (expected instanceof RegExp) {
      expect(result).toMatch(expected);
    } else {
      expect(result).toBe(expected);
    }
  }
});

test('タイムゾーン表記を取り除けること', () => {
  const list: [str: string, expected: string][] = [
    // UTC (Z)
    ['2026-12-20T17:39:00Z', '2026-12-20T17:39:00'],
    ['2026-12-20T17:39:00z', '2026-12-20T17:39:00'],
    // オフセット（拡張形式 / 基本形式 / 時間のみ）
    ['2026-12-20T17:39:00+09:00', '2026-12-20T17:39:00'],
    ['2026-12-20T17:39:00-05:00', '2026-12-20T17:39:00'],
    ['2026-12-20T17:39:00+0900', '2026-12-20T17:39:00'],
    ['2026-12-20T17:39:00+09', '2026-12-20T17:39:00'],
    // 小数秒
    ['2026-12-20T17:39:00.123Z', '2026-12-20T17:39:00.123'],
    ['2026-12-20T17:39:00.123+09:00', '2026-12-20T17:39:00.123'],
    // 秒なし
    ['2026-12-20T17:39Z', '2026-12-20T17:39'],
    ['2026-12-20T17:39+09:00', '2026-12-20T17:39'],
    // スペース区切り / タイムゾーン前に空白
    ['2026-12-20 17:39:00Z', '2026-12-20 17:39:00'],
    ['2026-12-20 17:39:00 +09:00', '2026-12-20 17:39:00'],
    ['2026-12-20 17:39 -0500', '2026-12-20 17:39'],
  ];

  for (const [str, expected] of list) {
    expect(stripTimezone(str)).toBe(expected);
  }
});

test('タイムゾーン表記がない文字列は変更されないこと', () => {
  const list = ['2026-12-20T17:39:00', '2026-12-20 17:39', '2026-12-20', ''];

  for (const str of list) {
    expect(stripTimezone(str)).toBe(str);
  }
});
