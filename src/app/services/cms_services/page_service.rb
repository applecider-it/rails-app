# frozen_string_literal: true

require "net/http"
require "json"

# ワードプレスAPIの固定ページ管理
class CmsServices::PageService
  def initialize
    @cms_service = CmsServices::CmsService.new
  end

  # 固定ページ1件取得
  # 
  # 存在しないときは nil を返す
  def page(slug)
    uri = URI("#{@cms_service.base_url}/wp-json/wp/v2/pages")

    # slug で絞り込む場合は結果は配列で返る
    uri.query = URI.encode_www_form(
      slug: slug.to_s,
      _fields: "id,date,title,content"
    )

    res = @cms_service.http_get(uri)
    pages = JSON.parse(res.body)

    Rails.logger.debug { "[WordPress] pages:\n#{JSON.pretty_generate(pages)}" }

    pages.first
  end
end