# frozen_string_literal: true

# ブログ一覧関連管理
class PostServices::ListService
  # 一覧取得
  def get_list
    Post
      .published
      .order(published_at: :desc)
  end

  # １件取得
  def find_one(id)
    Post
      .published
      .find(id)
  end
end
