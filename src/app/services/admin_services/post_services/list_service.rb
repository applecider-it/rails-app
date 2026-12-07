# frozen_string_literal: true

# 管理画面　ブログ一覧関連管理
class AdminServices::PostServices::ListService
  # 一覧取得
  def get_list(page, keyword)
    Post
      .order(id: :desc)
      .search_by_keyword(keyword)
      .page(page)
      .per(10)
  end
end
