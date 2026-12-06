/** 表示中のアプリケーション用ヘッダー */
export const getVisibleAppHeader = (): HTMLElement | null => {
  const headers = document.querySelectorAll<HTMLElement>(
    'div#app-layout-header-container > header',
  );
  return (
    Array.from(headers).find((el) => {
      const style = getComputedStyle(el);
      const rect = el.getBoundingClientRect();
      return (
        style.display !== 'none' &&
        style.visibility !== 'hidden' &&
        rect.width > 0 &&
        rect.height > 0
      );
    }) ?? null
  );
};
