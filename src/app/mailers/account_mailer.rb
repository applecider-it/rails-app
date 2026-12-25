class AccountMailer < ApplicationMailer
  def reset_password(user)
    @user = user
    mail subject: "パスワード再設定", to: user.email_address
  end

  def email_confirmation(user)
    @user = user
    mail subject: "メールアドレス確認", to: user.email_address
  end
end
