const IMAGE_EXTENSIONS = [
  'jpg',
  'jpeg',
  'png',
  'gif',
  'webp',
  'avif',
  'bmp',
  'svg',
];

/** URLのパス部分からファイル名を取り出す（クエリやエンコードを考慮） */
export const getFileName = (url: string): string => {
  try {
    const path = new URL(url, window.location.origin).pathname;
    return decodeURIComponent(path.split('/').pop() ?? '');
  } catch {
    return url;
  }
};

/** 拡張子で画像かどうか判定する */
export const isImageUrl = (url: string): boolean => {
  const ext = getFileName(url).split('.').pop()?.toLowerCase() ?? '';
  return IMAGE_EXTENSIONS.includes(ext);
};
