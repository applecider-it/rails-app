# frozen_string_literal: true

require "csv"

# 管理画面　ブログCSV関連管理
class AdminServices::PostServices::CsvService
  # CSV生成
  def generate_csv(posts)
    csv = CSV.generate(headers: true) do |csv|
      csv << [
        Post.human_attribute_name(:id),
        Post.human_attribute_name(:title),
        Post.human_attribute_name(:body),
        Post.human_attribute_name(:active),
        Post.human_attribute_name(:published_at),
        Post.human_attribute_name(:created_at)
      ]
      posts.each do |post|
        csv << [
          post.id,
          post.title,
          post.body,
          post.active,
          post.published_at ? I18n.l(post.published_at, format: :long) : nil,
          I18n.l(post.created_at, format: :long)
        ]
      end
    end

    # Excelで開いても文字化けしないようBOMを付ける
    bom = "\uFEFF"
    csv = bom + csv

    filename = "posts-#{Time.current.strftime('%Y%m%d%H%M%S')}.csv"
    type = "text/csv; charset=utf-8"

    {
      csv: csv,
      filename: filename,
      type: type
    }
  end
end
