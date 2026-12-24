# frozen_string_literal: true

# ユーザーモデル
#
# ドキュメント
# /documents/models/user.md
class User < ApplicationRecord
  has_secure_password
  include Discard::Model

  has_many :user_tweets

  before_discard :quick_destory_all_relations

  validates :name, presence: true
  validates :email_address,
    presence: true,
    format: { with: URI::MailTo::EMAIL_REGEXP, allow_blank: true },
    uniqueness: true

  # パスワードリセットの時だけ入力チェック
  validates :password, :password_confirmation, presence: true, on: :password_reset

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?

    pattern = "%#{sanitize_sql_like(keyword)}%"

    where("users.email_address LIKE :q OR users.name LIKE :q", q: pattern)
  }

  # 関連テーブル全てを高速に削除
  private def quick_destory_all_relations
    # ツイートは論理削除
    user_tweets.kept.update_all(discarded_at: Time.current)
  end
end
