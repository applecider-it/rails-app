# frozen_string_literal: true

# ブログ投稿モデル
#
# ドキュメント
# /documents/models/post.md
class Post < ApplicationRecord
  validates :title, presence: true
  validates :body, presence: true
  # アクティブにするときは、公開日時は必須
  validates :published_at, presence: true, if: :active?

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?

    pattern = "%#{sanitize_sql_like(keyword)}%"

    where(
      "posts.title LIKE :q OR posts.body LIKE :q", q: pattern
    )
  }

  # アクティブスコープ
  scope :active, -> { where(active: true) }

  # 公開されているかのスコープ
  scope :published, ->(limit = Time.current) {
    active
    # 公開日時以降のみ
    .where(published_at: ..Time.current)
  }

  # 一覧用テキスト
  def excerpt(length:)
    text = ActionController::Base.helpers.strip_tags(body.to_s)
    text = CGI.unescapeHTML(text).squish
    text.truncate(length)
  end
end
