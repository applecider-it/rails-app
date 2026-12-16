# frozen_string_literal: true

# 管理画面　ブログ一覧関連管理
class AdminServices::PostServices::ListService
  # 一覧取得
  def get_list(page, keyword, format)
    posts = Post
      .order(id: :desc)
      .search_by_keyword(keyword)

    if format != "csv"
      posts = posts.page(page)
        .per(3)
    end
    
    posts
  end
end
