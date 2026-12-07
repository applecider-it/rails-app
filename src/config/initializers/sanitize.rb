# frozen_string_literal: true

# サニタイズの変更
# 
# 新しいCSSには適応できていないので、変更が必要
# 
# 参考
# gems/loofah-2.25.3/lib/loofah/html5/safelist.rb

Rails.application.config.after_initialize do
  safe_list = Loofah::HTML5::SafeList

  # 許可するスタイル追加
  if defined?(safe_list::ALLOWED_CSS_PROPERTIES)
    safe_list::ALLOWED_CSS_PROPERTIES.merge(
      %w[
        grid-template-columns
        grid-template-rows
        grid-column
        grid-row
        gap
        row-gap
        column-gap
      ]
    )
  end

  # 許可する単位追加
  if defined?(safe_list::ALLOWED_CSS_KEYWORDS)
    safe_list::ALLOWED_CSS_KEYWORDS.merge(%w[fr])
  end

  # 許可するCSS関数追加
  if defined?(safe_list::ALLOWED_CSS_FUNCTIONS)
    safe_list::ALLOWED_CSS_FUNCTIONS.merge(%w[repeat minmax])
  end
end