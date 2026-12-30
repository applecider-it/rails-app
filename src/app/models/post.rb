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
    # 本文を文字列にして（nilなら空文字）、HTMLタグを除去する
    text = ActionController::Base.helpers.strip_tags(body.to_s)
    # &amp; などの文字参照を元の文字に戻し、連続する空白や改行を1つの半角スペースにまとめる
    text = CGI.unescapeHTML(text).squish
    # 指定の文字数（末尾の「...」を含む）に切り詰めて返す
    text.truncate(length)
  end
end
