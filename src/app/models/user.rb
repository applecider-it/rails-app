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

  # メールアドレス確認トークン用の設定
  def self.email_confirmation_token_expires_in = 24.hours
  def email_confirmation_token_expires_in = self.class.email_confirmation_token_expires_in
  generates_token_for :email_confirmation, expires_in: email_confirmation_token_expires_in do
    # この値が変わるとトークンは無効になる
    [ email_address, confirmed_at ]
  end
  def email_confirmation_token = generate_token_for(:email_confirmation)
  def self.find_by_email_confirmation_token!(token) = find_by_token_for!(:email_confirmation, token)

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?

    pattern = "%#{sanitize_sql_like(keyword)}%"

    where("users.email_address LIKE :q OR users.name LIKE :q", q: pattern)
  }

  # 確認済み用スコープ
  scope :confirmed, -> {
    where.not(confirmed_at: nil)
  }

  # メールアドレス確認済みか判断
  def confirmed? = confirmed_at.present?

  # メールアドレス確認済みにする
  # 
  # すでに確認済みの場合は何もしない
  def confirm
    self.confirmed_at = Time.current unless self.confirmed_at
  end

  # 関連テーブル全てを高速に削除
  private def quick_destory_all_relations
    # ツイートは論理削除
    user_tweets.kept.update_all(discarded_at: Time.current)
  end
end
