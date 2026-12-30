# 管理画面アカウント管理用メーラー
class AdminAccountMailer < ApplicationMailer
  # 管理者パスワード再設定メール
  def reset_password(admin_user)
    @admin_user = admin_user

    @url = edit_admin_account_password_url(@admin_user.password_reset_token)
    @expires_in = @admin_user.password_reset_token_expires_in

    mail subject: "管理者パスワード再設定", to: admin_user.email_address
  end
end
