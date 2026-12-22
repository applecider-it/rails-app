# frozen_string_literal: true

# ユーザーモデル
#
# ドキュメント
# /documents/models/user.md
class User < ApplicationRecord
  include Discard::Model

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :confirmable, :lockable, :trackable,
         :omniauthable, omniauth_providers: [ :google_oauth2 ]

  has_many :user_tweets

  before_discard :quick_destory_all_relations

  validates :name, presence: true

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?

    pattern = "%#{sanitize_sql_like(keyword)}%"

    where("users.email LIKE :q OR users.name LIKE :q", q: pattern)
  }

  # ログイン可能かチェック
  #
  # Devise が内部で使ってるメソッド
  def active_for_authentication?
    super && !discarded?
  end

  # アカウントが無効な理由のメッセージに使われるキーを返す
  #
  # 言語ファイルの、devise.failure.{returnvalue}を表示
  #
  # Devise が内部で使ってるメソッド
  def inactive_message
    discarded? ? :deleted_account : super
  end

  # メーラーを設定
  #
  # Devise が内部で使ってるメソッド
  def devise_mailer
    UserDeviseMailer
  end

  # 失敗できるログイン回数
  #
  # Devise が内部で使ってるメソッド
  def self.maximum_attempts
    5
  end

  # メールアドレス変更時にメールを送信
  #
  # Devise が内部で使ってるメソッド
  def self.send_email_changed_notification
    true
  end

  # パスワード変更時にメールを送信
  #
  # Devise が内部で使ってるメソッド
  def self.send_password_change_notification
    true
  end

  # 関連テーブル全てを高速に削除
  private def quick_destory_all_relations
    # ツイートは論理削除
    user_tweets.kept.update_all(discarded_at: Time.current)
  end
end
