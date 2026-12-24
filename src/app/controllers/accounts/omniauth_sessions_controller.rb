# 外部認証管理
class Accounts::OmniauthSessionsController < ApplicationController
  # googleからのコールバック
  def google_oauth2
    omniauth_service = UserServices::OmniauthService.new

    if user = omniauth_service.from_omniauth(request.env["omniauth.auth"])
      @app_auth.login user
      redirect_to @app_auth.after_login_url, notice: t("app.messages.logged_in")
    else
      redirect_to new_account_session_path, alert: t("app.messages.login_error")
    end
  end

  # 外部サービスからのエラー
  def failure
    redirect_to root_path, alert: t("app.messages.login_error")
  end
end
