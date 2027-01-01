# frozen_string_literal: true

# リッチテキスト管理
class DataServices::RichtextService
  # 表示用にサニタイズしたHTMLを返す
  #
  # その他の設定内容はこちら参照
  # /config/initializers/sanitize.rb
  def self.sanitize(val)
    allowed_tags = (
      ActionView::Base.sanitized_allowed_tags.to_a +
      %w[table tbody thead tr th td colgroup col]
    )

    allowed_attributes = (
      ActionView::Base.sanitized_allowed_attributes.to_a +
      %w[style width height]
    )

    ActionController::Base.helpers.sanitize(
      val,
      tags: allowed_tags,
      attributes: allowed_attributes
    )
  end

  # 一覧用テキスト
  def self.excerpt(val, length:)
    # 文字列にして（nilなら空文字）、HTMLタグを除去する
    text = ActionController::Base.helpers.strip_tags(val.to_s)
    # &amp; などの文字参照を元の文字に戻し、連続する空白や改行を1つの半角スペースにまとめる
    text = CGI.unescapeHTML(text).squish
    # 指定の文字数（末尾の「...」を含む）に切り詰めて返す
    text.truncate(length)
  end
end
