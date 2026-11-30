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
      _fields: "id,date,title,excerpt"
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

  # 投稿1件取得(存在しないIDのときは nil を返す)
  def post(id)
    # 記事IDをパスに付けると1件だけ取得できる
    uri = URI("#{@cms_service.base_url}/wp-json/wp/v2/posts/#{Integer(id)}")

    # 詳細表示に必要な項目だけを指定する(本文 content を含める)
    uri.query = URI.encode_www_form(
      _fields: "id,date,title,content"
    )

    res = @cms_service.http_get(uri)
    post = JSON.parse(res.body)

    Rails.logger.debug { "[WordPress] post:\n#{JSON.pretty_generate(post)}" }

    # レコードが見つからないときはnil
    if res.is_a?(Net::HTTPNotFound)
      Rails.logger.info("[WordPress] post not found: id=#{id}")
      return nil
    end

    post
  end
end