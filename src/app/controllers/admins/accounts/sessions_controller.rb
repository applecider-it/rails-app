# ログインコントローラー
class Admins::Accounts::SessionsController < Admins::ApplicationController
  before_action :authenticate_admin_user!, only: %i[ destroy ]
  before_action :app_admin_redirect_if_signed_in, only: %i[ new create ]

  # 回数制限
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> {
    redirect_to new_admin_account_session_path, alert: t("app.errors.rate_limit_error")
  }

  # ログイン画面
  def new
  end

  # ログイン処理
  def create
    store_service = AdminServices::AdminUserServices::OperationHistoryServices::StoreService.new

    if admin_user = AdminUser.kept.authenticate_by(params.permit(:email_address, :password))
      # ログインが通った時

      @app_admin_auth.login admin_user

      store_service.after_login(admin_user, request)

      redirect_to @app_admin_auth.after_login_path, notice: t("app.messages.logged_in")
    else
      # ログイン失敗時

      flash.now[:alert] = t("app.errors.login_error")
      render :new
    end
  end

  # ログアウト処理
  def destroy
    store_service = AdminServices::AdminUserServices::OperationHistoryServices::StoreService.new

    admin_user = current_admin_user

    @app_admin_auth.logout

    store_service.after_logout(admin_user, request)

    redirect_to new_admin_account_session_path, status: :see_other
  end
end
