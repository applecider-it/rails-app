import { test, expect } from 'vitest';
import { escapeHtml } from '@/services/data/html';

test('HTML の特殊文字がエスケープされること', () => {
  const list = [
    ['&', '&amp;'],
    ['<', '&lt;'],
    ['>', '&gt;'],
    ['"', '&quot;'],
    ["'", '&#039;'],
    // タグ
    ['<div>text</div>', '&lt;div&gt;text&lt;/div&gt;'],
    // XSS の典型例
    [
      '<script>alert("xss")</script>',
      '&lt;script&gt;alert(&quot;xss&quot;)&lt;/script&gt;',
    ],
    // 属性値の中
    ['" onmouseover="alert(1)', '&quot; onmouseover=&quot;alert(1)'],
    ["' onclick='alert(1)", '&#039; onclick=&#039;alert(1)'],
    // 複数の特殊文字が混在
    [
      'Text1 & Text2 \' "Text3" <1>',
      'Text1 &amp; Text2 &#039; &quot;Text3&quot; &lt;1&gt;',
    ],
  ];

  for (const row of list) {
    expect(escapeHtml(row[0])).toBe(row[1]);
  }
});

test('& が二重にエスケープされないこと', () => {
  // 先に & を置換しているので、後続で作られた &lt; などの & は再置換されない
  expect(escapeHtml('<')).toBe('&lt;');
  // 入力にすでにエスケープ済みの文字列が含まれる場合は、& が再度エスケープされる（仕様）
  expect(escapeHtml('&lt;')).toBe('&amp;lt;');
});

test('特殊文字を含まない文字列は変更されないこと', () => {
  const list = ['hello', 'こんにちは', '2026-12-20 17:39:00', 'a b\tc\nd', ''];

  for (const str of list) {
    expect(escapeHtml(str)).toBe(str);
  }
});

test('文字列以外は String() で文字列化されてからエスケープされるためエラーにならないこと', () => {
  expect(escapeHtml(123)).toBe('123');
});
