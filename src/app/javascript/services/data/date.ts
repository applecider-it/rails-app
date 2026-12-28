export type DateFormatType = 'time-default' | 'time-long' | 'date-long';

/**
 * 日付のフォーマット
 *
 * ```
 * type:
 * time-default: YYYY年MM月DD日(W) HH時MM分SS秒 TZ
 * time-long: YYYY/MM/DD HH:MM:SS
 * date-long: YYYY/MM/DD
 * ```
 */
export function dateFormat(obj: Date, type: DateFormatType) {
  const days = ['日', '月', '火', '水', '木', '金', '土'];

  const pad = (num: number) => String(num).padStart(2, '0');

  const yyyy = obj.getFullYear();
  const mm = obj.getMonth() + 1;
  const dd = obj.getDate();

  const hh = obj.getHours();
  const mi = obj.getMinutes();
  const ss = obj.getSeconds();

  const mmPad = pad(mm);
  const ddPad = pad(dd);

  const hhPad = pad(hh);
  const miPad = pad(mi);
  const ssPad = pad(ss);

  const w = days[obj.getDay()];

  // getTimezoneOffset() は JST で -540 を返すので、符号を反転する
  const offset = -obj.getTimezoneOffset();
  const sign = offset >= 0 ? '+' : '-';
  const abs = Math.abs(offset);
  const z = `${sign}${pad(Math.floor(abs / 60))}${pad(abs % 60)}`;

  if (type === 'time-default') {
    return `${yyyy}年${mmPad}月${ddPad}日(${w}) ${hhPad}時${miPad}分${ssPad}秒 ${z}`;
  } else if (type === 'time-long') {
    return `${yyyy}/${mmPad}/${ddPad} ${hhPad}:${miPad}:${ssPad}`;
  } else if (type === 'date-long') {
    return `${yyyy}/${mmPad}/${ddPad}`;
  }

  throw Error(`dateFormat() error. Invalid Type: ${type}`);
}

/**
 * 文字列から日付のフォーマット
 *
 * 詳細は`dateFormat()`参照。
 */
export function dateFormatByStr(str: string, type: DateFormatType) {
  return dateFormat(new Date(stripTimezone(str)), type);
}

/**
 * タイムゾーン部分（Z, +09:00, +0900, +09）だけを取り除く
 *
 * これを通すと、サーバーから送られてきた情報が、Date()を通しても、そのまま表示される。
 *
 * こうすると、そのまま表示される理由は、
 *
 * 1. new Date()でタイムゾーン付きのオブジェクトに変換される。
 * 2. 出力時に、タイムゾーンにあわせた出力になる。
 *
 * つまり、内部的なデータは、ブラウザ上のタイムゾーンにあわせた、タイムゾーン付きのデータに変換されている。
 * そのため、この関数を通したオブジェクトは使いまわさないほうが無難。
 */
export function stripTimezone(str: string) {
  return str.replace(
    /([T ]\d{2}:\d{2}(?::\d{2}(?:\.\d+)?)?)\s*(?:Z|[+-]\d{2}(?::?\d{2})?)$/i,
    '$1',
  );
}
