class Account::SessionsController < ApplicationController
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_path, alert: "Try again later." }

  def new
  end

  def create
    if user = User.authenticate_by(params.permit(:email_address, :password))
      @app_auth.login user
      redirect_to @app_auth.after_login_url
    else
      redirect_to new_account_session_path, alert: "Try another email address or password."
    end
  end

  def destroy
    @app_auth.logout
    redirect_to new_account_session_path, status: :see_other
  end
end
