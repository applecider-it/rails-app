# frozen_string_literal: true

# ブログ一覧関連管理
class PostServices::ListService
  # 一覧取得
  def get_list
    Post
      .order(id: :desc)
  end
end
