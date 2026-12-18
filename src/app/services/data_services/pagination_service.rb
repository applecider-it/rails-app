# frozen_string_literal: true

# 改ページ関連管理
class DataServices::PaginationService
  # ページネーションのメタ情報
  def self.pagination_meta(pagy)
    series = []

    pagy.send(:series).each do |item|
      case item
      when Integer
        series.push({
          type: :page,
          page: item
        })
      when String
        series.push({
          type: :current,
          page: item.to_i
        })
      when :gap
        series.push({
          type: :gap,
          page: nil
        })
      end
    end

    {
      page: pagy.page,
      pages: pagy.pages,
      previous: pagy.previous,
      next: pagy.next,
      count: pagy.count,
      series: series,
    }
  end
end
