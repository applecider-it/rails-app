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
         :omniauthable, omniauth_providers: [:google_oauth2]

  has_many :user_tweets
  has_many :user_files

  before_discard :quick_destory_all_relations

  validates :name, presence: true

  # キーワード検索用スコープ
  scope :search_by_keyword, ->(keyword) {
    return all if keyword.blank?
    where("email LIKE ?", "%#{sanitize_sql_like(keyword)}%")
  }

  # JSONで出力可能な項目
  def self.public_json_attributes
    %i[id name email]
  end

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

  # 関連テーブル全てを高速に削除
  private def quick_destory_all_relations
    # ツイートは論理削除
    user_tweets.kept.update_all(discarded_at: Time.current)

    # ファイルは物理削除
    user_files.destroy_all
  end
end
