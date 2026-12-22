# frozen_string_literal: true

# 管理者モデル
#
# ドキュメント
# /documents/models/admin_user.md
class AdminUser < ApplicationRecord
  include Discard::Model

  devise :database_authenticatable,
         :recoverable, :validatable,
         :timeoutable, :lockable, :trackable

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

  # 失敗できるログイン回数
  #
  # Devise が内部で使ってるメソッド
  def self.maximum_attempts
    3
  end

  # タイムアウトまでの時間
  #
  # Devise が内部で使ってるメソッド
  def timeout_in
    if Rails.env.development?
      1.week
      # 1.second  # 動作確認用
    else
      30.minutes
    end
  end

  # アンロック方法
  #
  # Devise が内部で使ってるメソッド
  def self.unlock_strategy
    :none
  end
end
