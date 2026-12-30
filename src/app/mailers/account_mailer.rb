class AccountMailer < ApplicationMailer
  def reset_password(user)
    @user = user
    mail subject: "パスワード再設定", to: user.email_address
  end

  def email_confirmation(user)
    @user = user
    @url = edit_account_confirmation_url(@user.generate_token_for(:email_confirmation))
    @expires_in = @user.class.email_confirmation_token_expires_in
    mail subject: "メールアドレス確認", to: user.email_address
  end

  def update_email_address(user)
    @user = user
    mail subject: "メールアドレス更新", to: user.unconfirmed_email_address
  end
end
