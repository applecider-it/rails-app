# frozen_string_literal: true

# ユーザーツイートモデル
#
# ドキュメント
# /documents/models/user_tweet.md
class UserTweet < ApplicationRecord
  include Discard::Model

  belongs_to :user

  validates :content, presence: true, length: { maximum: 140 }

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?

    pattern = "%#{sanitize_sql_like(keyword)}%"

    where("user_tweets.content LIKE :q", q: pattern)
  }
end
