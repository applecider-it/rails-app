class Account::OmniauthSessionsController < ApplicationController
  def create
    omniauth_service = UserServices::OmniauthService.new

    if user = omniauth_service.from_omniauth(request.env["omniauth.auth"])
      @app_auth.login user
      redirect_to @app_auth.after_login_url
    else
      redirect_to new_account_session_path, alert: "Googleログインに失敗しました"
    end
  end

  def failure
    redirect_to new_account_session_path, alert: "Googleログインに失敗しました"
  end
end