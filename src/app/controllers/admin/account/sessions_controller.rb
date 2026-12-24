class Admin::Account::SessionsController < Admin::BaseController
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_admin_account_session_path, alert: "Try again later." }

  def new
  end

  def create
    if admin_user = AdminUser.authenticate_by(params.permit(:email_address, :password))
      @app_admin_auth.login admin_user
      redirect_to @app_admin_auth.after_login_url
    else
      redirect_to new_admin_account_session_path, alert: "Try another email address or password."
    end
  end

  def destroy
    @app_admin_auth.logout
    redirect_to new_admin_account_session_path, status: :see_other
  end
end
