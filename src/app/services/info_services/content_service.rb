# frozen_string_literal: true

# コンテンツ管理
class InfoServices::ContentService
  # コンテンツ情報を返す
  # 
  # 無効な場合はnil
  def get_content(slug)
    return nil unless content_names.include?(slug)

    {
      template: "content/#{slug}",
    }
  end

  # 有効なコンテンツ名一覧
  def content_names
    [
      "product1",
    ]
  end
end