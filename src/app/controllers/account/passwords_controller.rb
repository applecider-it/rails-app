# パスワード再設定コントローラー
class Account::PasswordsController < ApplicationController
  before_action :set_user_by_token, only: %i[ edit update ]

  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_account_password_path, alert: "Try again later." }

  # パスワード再設定メール送信画面
  def new
  end

  # パスワード再設定メール送信処理
  def create
    if user = User.find_by(email_address: params[:email_address])
      PasswordsMailer.reset(user).deliver_later
    end

    redirect_to new_account_session_path, notice: t("app.messages.sent")
  end

  # パスワード再設定画面
  def edit
  end

  # パスワード再設定処理
  def update
    if @user.update(params.permit(:password, :password_confirmation))
      redirect_to new_account_session_path, notice: t("app.messages.updated")
    else
      redirect_to edit_account_password_path(params[:token]), alert: t("app.messages.password_confirmation_error")
    end
  end

  # トークンからユーザー設定
  private def set_user_by_token
    @user = User.find_by_password_reset_token!(params[:token])
  rescue ActiveSupport::MessageVerifier::InvalidSignature
    redirect_to new_account_password_path, alert: t("app.messages.password_reset_token_error")
  end
end
