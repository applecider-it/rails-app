# frozen_string_literal: true

module ApplicationHelper
  # 項目エラー表示
  def app_field_error(form, field)
    return unless form.object.errors[field].any?

    content_tag(:div, form.object.errors[field].first, class: "text-red-600")
  end

  # 表示用にサニタイズしたHTMLを返す
  def app_sanitize_richtext(val)
    DataServices::RichtextService.sanitize_richtext(val)
  end

  # 検索条件などを残したページネーション用リンク
  def app_page_path_with_query(page)
    url_for(request.query_parameters.merge(page: page))
  end
end
