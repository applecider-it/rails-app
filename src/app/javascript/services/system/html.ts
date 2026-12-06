/** アプリケーション用ヘッダー */
export const getAppHeader = (): HTMLElement | null => {
  return document.querySelector<HTMLElement>('header#app-layout-header');
};
