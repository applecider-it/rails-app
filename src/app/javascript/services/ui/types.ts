/** トーストの型 */
export type Toast = {
  id: number;
  message: string;
  type: string;
};

export type Toasts = Toast[];

/** ページネーションのメタ情報のページリンク用情報 */
type PaginationMetaSeries =
  | {
      type: 'page' | 'current';
      page: number;
    }
  | {
      type: 'gap';
      page: null;
    };

/** ページネーションのメタ情報 */
export type PaginationMeta = {
  page: number;
  pages: number;
  previous: number | null;
  next: number | null;
  count: number;
  series: PaginationMetaSeries[];
};
