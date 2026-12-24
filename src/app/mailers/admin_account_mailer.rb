class AdminAccountMailer < ApplicationMailer
  def reset_password(admin_user)
    @admin_user = admin_user
    mail subject: "パスワード再設定", to: admin_user.email_address
  end
end
