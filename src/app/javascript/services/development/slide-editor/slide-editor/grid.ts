/** グリッドの1マスのサイズ(px) */
export const GRID_SIZE = 10;

/** 値をグリッドに吸着させる */
export const snap = (value: number, grid: number = GRID_SIZE) =>
  Math.round(value / grid) * grid;
