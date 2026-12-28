# パスワード再設定コントローラー
class Accounts::PasswordsController < ApplicationController
  before_action :redirect_if_user_signed_in
  before_action :set_user_by_token, only: %i[ edit update ]

  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> {
    redirect_to new_account_password_path, alert: t("app.errors.rate_limit_error")
  }

  # パスワード再設定メール送信画面
  def new
  end

  # パスワード再設定メール送信処理
  def create
    if params[:email_address] == ""
      flash.now[:alert] = t("app.errors.input_error")
      render :new
      return
    end

    if user = User.kept.confirmed.find_by(email_address: params[:email_address])
      AccountMailer.reset_password(user).deliver_later!
    end

    redirect_to new_account_session_path, notice: t("app.messages.sent")
  end

  # パスワード再設定画面
  def edit
  end

  # パスワード再設定処理
  def update
    @user.assign_attributes(params.expect(user: [ :password, :password_confirmation ]))

    if @user.save(context: :password_reset)
      redirect_to new_account_session_path, notice: t("app.messages.updated")
    else
      render :edit
    end
  end

  # トークンからユーザー設定
  private def set_user_by_token
    @user = User.kept.confirmed.find_by_password_reset_token!(params[:token])
  rescue ActiveSupport::MessageVerifier::InvalidSignature
    redirect_to new_account_password_path, alert: t("app.errors.password_reset_token_error")
  end
end
