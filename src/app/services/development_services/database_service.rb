# frozen_string_literal: true

# 開発者向けページのDB関連
class DevelopmentServices::DatabaseService
  # 管理者作成
  #
  # 無料版のrenderで必要なためある処理
  # 本番に残さないように注意
  def create_admin
    unless AdminUser.exists?(email_address: "admin@example.com")
      AdminUser.create!(
        name: "admin",
        email_address: "admin@example.com",
        superuser: true,
        password: "adminadmin",
        password_confirmation: "adminadmin"
      )
    end
  end

  # すべてのユーザーを確認済みにする
  #
  # 無料版のrenderで必要なためある処理
  # 本番に残さないように注意
  def confirm_all_users
    User.all.each do |user|
      user.confirm
      user.save!
    end
  end
end
