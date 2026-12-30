# アカウント管理用メーラー
class AccountMailer < ApplicationMailer
  # パスワード再設定メール
  def reset_password(user)
    @user = user

    @url = edit_account_password_url(@user.password_reset_token)
    @expires_in = @user.password_reset_token_expires_in

    mail subject: "パスワード再設定", to: user.email_address
  end

  # メールアドレス確認メール
  def email_confirmation(user)
    @user = user

    @url = edit_account_confirmation_url(@user.generate_token_for(:email_confirmation))
    @expires_in = @user.class.email_confirmation_token_expires_in

    mail subject: "メールアドレス確認", to: user.email_address
  end

  # メールアドレス更新メール
  def update_email_address(user)
    @user = user

    @url = edit_account_email_address_url(@user.generate_token_for(:email_address))
    @expires_in = @user.class.email_address_token_expires_in

    mail subject: "メールアドレス更新", to: user.unconfirmed_email_address
  end
end
