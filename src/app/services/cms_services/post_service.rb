# frozen_string_literal: true

require "net/http"
require "json"

# ワードプレスAPIの投稿管理
class CmsServices::PostService
  def initialize
    @cms_service = CmsServices::CmsService.new
  end

  # 投稿一覧取得
  def posts(per_page, page)
    uri = URI("#{@cms_service.base_url}/wp-json/wp/v2/posts")

    uri.query = URI.encode_www_form(
      per_page: per_page,
      page: page,
      _fields: "id,slug,date,title,excerpt"
    )

    res = @cms_service.http_get(uri)

    # 対象のページのデータだけ
    posts = JSON.parse(res.body)

    Rails.logger.debug { "[WordPress] posts:\n#{JSON.pretty_generate(posts)}" }

    total = res["X-WP-Total"].to_i
    total_pages = res["X-WP-TotalPages"].to_i

    Rails.logger.debug { "[WordPress] total:\n#{total}" }
    Rails.logger.debug { "[WordPress] total_pages:\n#{total_pages}" }

    # posts は現在のページ分だけで正常に動作します。
    # total_count が posts.size より大きければ、Kaminari はその配列を「現在ページの中身」として扱います。
    Kaminari.paginate_array(posts, total_count: total)
      .page(page)
      .per(per_page)
  end

  # 投稿1件取得
  # 
  # 存在しないときは nil を返す
  def post(slug)
    uri = URI("#{@cms_service.base_url}/wp-json/wp/v2/posts")

    # slug で絞り込む場合は結果は配列で返る
    uri.query = URI.encode_www_form(
      slug: slug.to_s,
      _fields: "id,date,title,content"
    )

    res = @cms_service.http_get(uri)
    posts = JSON.parse(res.body)

    Rails.logger.debug { "[WordPress] posts:\n#{JSON.pretty_generate(posts)}" }

    posts.first
  end
end