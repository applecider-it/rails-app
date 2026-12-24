# ログインコントローラー
class Account::SessionsController < ApplicationController
  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_account_session_path, alert: "Try again later." }

  # ログイン画面
  def new
    @alert = nil
  end

  # ログイン処理
  def create
    if user = User.authenticate_by(params.permit(:email_address, :password))
      @app_auth.login user
      redirect_to @app_auth.after_login_url, notice: t("app.messages.logged_in")
    else
      @alert = t("app.messages.login_error")
      render :new
    end
  end

  # ログアウト処理
  def destroy
    @app_auth.logout
    redirect_to new_account_session_path, status: :see_other
  end
end
