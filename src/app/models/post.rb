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
end
