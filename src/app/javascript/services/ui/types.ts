/** トーストの型 */
export type Toast = {
  id: number;
  message: string;
  type: string;
};

export type Toasts = Toast[];

/** ページネーションのメタ情報のページ情報 */
type PaginationMetaPage =
  | {
      type: 'page';
      page: number;
      current: boolean;
      rel: string;
    }
  | {
      type: 'gap';
    };

/** ページネーションのメタ情報 */
export type PaginationMeta = {
  current_page: number;
  next_page: number;
  prev_page: number;
  total_pages: number;
  total_count: number;
  per_page: number;
  is_out_of_range: boolean;
  is_first_page: boolean;
  is_last_page: boolean;
  pages: PaginationMetaPage[];
};
