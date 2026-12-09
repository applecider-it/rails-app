# frozen_string_literal: true

# リッチテキスト管理
class DataServices::RichtextService
  # 表示用にサニタイズしたHTMLを返す
  # 
  # その他の設定内容はこちら参照
  # /config/initializers/sanitize.rb
  def self.sanitize_richtext(val)
    allowed_tags = (
      ActionView::Base.sanitized_allowed_tags.to_a +
      %w[figure figcaption iframe] +
      %w[table tbody thead tr th td colgroup col]
    )

    allowed_attributes = (
      ActionView::Base.sanitized_allowed_attributes.to_a +
      %w[style srcset sizes loading decoding width height]
    )

    ActionController::Base.helpers.sanitize(
      val,
      tags: allowed_tags,
      attributes: allowed_attributes
    )
  end
end
