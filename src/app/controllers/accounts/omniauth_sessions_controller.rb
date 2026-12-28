# 外部認証管理
class Accounts::OmniauthSessionsController < ApplicationController
  # 外部認証からのコールバック
  def from_omniauth
    omniauth_service = UserServices::OmniauthService.new

    user = omniauth_service.from_omniauth(request.env["omniauth.auth"])

    if user.discarded?
      redirect_to @app_auth.login_path, alert: t("app.errors.invalid_user")
    else
      @app_auth.login user

      redirect_to @app_auth.after_login_path, notice: t("app.messages.logged_in")
    end
  end

  # 外部サービスからのエラー
  def failure
  end
end
