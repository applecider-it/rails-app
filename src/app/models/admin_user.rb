# frozen_string_literal: true

# 管理者モデル
# 
# ドキュメント
# /documents/models/admin_user.md
class AdminUser < ApplicationRecord
  devise :database_authenticatable, 
         :validatable,
         :timeoutable, :lockable, :trackable

  # ログイン管理者ユーザーのJSONで出力可能な項目
  # 
  # <meta name="admin-user" で利用するハッシュを返す
  def self.meta_info(admin_user)
    admin_user.as_json(only: %i[id email])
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
      #1.second  # 動作確認用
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
