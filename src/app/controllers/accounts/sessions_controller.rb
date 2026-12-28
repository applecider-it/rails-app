# ログインコントローラー
class Accounts::SessionsController < ApplicationController
  before_action :authenticate_user!, only: %i[ destroy ]
  before_action :app_redirect_if_signed_in, only: %i[ new create ]

  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> {
    redirect_to new_account_session_path, alert: t("app.errors.rate_limit_error")
  }

  # ログイン画面
  def new
  end

  # ログイン処理
  def create
    if user = User.kept.authenticate_by(params.permit(:email_address, :password))
      # ログインが通った時

      if user.confirmed?
        # メールアドレス確認済みの時

        @app_auth.login user

        redirect_to @app_auth.after_login_path, notice: t("app.messages.logged_in")
      else
        # メールアドレス確認できていない時

        flash.now[:alert] = t("app.errors.confirmation_error")
        render :new
      end
    else
      # ログイン失敗時

      flash.now[:alert] = t("app.errors.login_error")
      render :new
    end
  end

  # ログアウト処理
  def destroy
    @app_auth.logout
    redirect_to new_account_session_path, status: :see_other
  end
end
