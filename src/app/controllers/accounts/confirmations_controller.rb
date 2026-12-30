# メールアドレス確認コントローラー
class Accounts::ConfirmationsController < ApplicationController
  before_action :app_redirect_if_signed_in
  before_action :set_user_by_token, only: %i[ edit update ]

  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> {
    redirect_to new_account_confirmation_path, alert: t("app.errors.rate_limit_error")
  }

  # メールアドレス確認メール送信画面
  def new
  end

  # メールアドレス確認メール送信処理
  def create
    if params[:email_address] == ""
      flash.now[:alert] = t("app.errors.input_error")
      render :new
      return
    end

    if user = User.kept.unconfirmed.find_by(email_address: params[:email_address])
      AccountMailer.email_confirmation(user).deliver_later!
    end

    redirect_to new_account_session_path, notice: t("app.messages.sent")
  end

  # メールアドレス確認画面
  def edit
  end

  # メールアドレス確認処理
  def update
    @user.confirm
    @user.save!
    redirect_to new_account_session_path, notice: t("app.messages.confirmed")
  end

  # トークンからユーザー設定
  private def set_user_by_token
    @user = User.kept.unconfirmed.find_by_token_for!(:email_confirmation, params[:token])
  rescue ActiveSupport::MessageVerifier::InvalidSignature
    redirect_to new_account_confirmation_path, alert: t("app.errors.email_confirmation_token_error")
  end
end
