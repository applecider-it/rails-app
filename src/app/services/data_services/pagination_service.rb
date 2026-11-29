# frozen_string_literal: true

# ページネーション管理
class DataServices::PaginationService
  # ページネーションのメタ情報
  def self.pagination_meta(collection)
    {
      current_page: collection.current_page,
      next_page: collection.next_page,
      prev_page: collection.prev_page,
      total_pages: collection.total_pages,
      total_count: collection.total_count,
      per_page: collection.limit_value
    }
  end
end
