class Post < ApplicationRecord
  validates :title, presence: true
  validates :body, presence: true

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?
    where(
      "(title LIKE ? OR body LIKE ?)",
      "%#{sanitize_sql_like(keyword)}%",
      "%#{sanitize_sql_like(keyword)}%"
    )
  }

  # 一覧用テキスト
  def excerpt(length:)
    text = ActionController::Base.helpers.strip_tags(body.to_s)
    text = CGI.unescapeHTML(text).squish
    text.truncate(length)
  end
end
