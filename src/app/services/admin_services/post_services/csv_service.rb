# frozen_string_literal: true

require "csv"

# 管理画面　ブログCSV関連管理
class AdminServices::PostServices::CsvService
  # CSV生成
  def generate_csv(posts)
    csv = CSV.generate(headers: true) do |csv|
      csv << %w[ID タイトル 内容 作成日時]
      posts.each do |post|
        csv << [ post.id, post.title, post.body, post.created_at.strftime("%Y-%m-%d %H:%M:%S") ]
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
