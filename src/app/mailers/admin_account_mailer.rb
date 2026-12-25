class AdminAccountMailer < ApplicationMailer
  def reset_password(admin_user)
    @admin_user = admin_user
    mail subject: "管理者パスワード再設定", to: admin_user.email_address
  end
end
