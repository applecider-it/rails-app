# frozen_string_literal: true

# 改ページ関連管理
class DataServices::PaginationService
  # ページネーションのメタ情報
  def self.pagination_meta(pagy)
    {
      page: pagy.page,
      pages: pagy.pages,
      previous: pagy.previous,
      next: pagy.next,
      count: pagy.count,
      series: pagy.send(:series)
    }
  end
end
