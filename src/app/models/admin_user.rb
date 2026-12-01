# frozen_string_literal: true

# 管理者モデル
# 
# ドキュメント
# /documents/models/admin_user.md
class AdminUser < ApplicationRecord
  devise :database_authenticatable, 
         :validatable,
         :timeoutable, :lockable, :trackable

  # JSONで出力可能な項目
  def self.public_json_attributes
    %i[id email]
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
