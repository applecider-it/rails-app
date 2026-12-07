# frozen_string_literal: true

# ブログ一覧関連管理
class PostServices::ListService
  # 一覧取得
  def get_list(page)
    Post
      .order(id: :desc)
      .page(page)
      .per(10)
  end
end
