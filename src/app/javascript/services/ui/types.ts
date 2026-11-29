/** トーストの型 */
export type Toast = {
  id: number;
  message: string;
  type: string;
};

export type Toasts = Toast[];

/** ページネーションのメタ情報 */
export type PaginationMeta = {
  current_page: number;
  next_page: number;
  prev_page: number;
  total_pages: number;
  total_count: number;
  per_page: number;
};
