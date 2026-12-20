/** グリッドの1マスのサイズ(px) */
export const GRID_SIZE = 10;

/** 値をグリッドに吸着させる */
export const snap = (value: number, grid: number = GRID_SIZE) =>
  Math.round(value / grid) * grid;

const SAVEKEY = 'SlideEditor-useGrid';

/** グリッドの初期値 */
export const initailUseGrid = () => {
  const val = localStorage.getItem(SAVEKEY);
  if (!val) return true;
  return val === 'yes';
};

/** グリッドの保存 */
export const saveUseGrid = (flg: boolean) => {
  localStorage.setItem(SAVEKEY, flg ? 'yes' : 'no');
};
