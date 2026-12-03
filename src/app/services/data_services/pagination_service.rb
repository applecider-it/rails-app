# frozen_string_literal: true

# ページネーション管理
class DataServices::PaginationService
  # ページネーションのメタ情報
  def self.pagination_meta(collection, view_context)
    pages = DataServices::KaminariService.get_pages(collection, view_context)

    {
      current_page: collection.current_page,
      next_page: collection.next_page,
      prev_page: collection.prev_page,
      total_pages: collection.total_pages,
      total_count: collection.total_count,
      per_page: collection.limit_value,
      is_out_of_range: collection.out_of_range?,
      is_first_page: collection.first_page?,
      is_last_page: collection.last_page?,
      pages: pages,
    }
  end
end
