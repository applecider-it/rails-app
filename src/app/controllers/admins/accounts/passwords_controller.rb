# パスワード再設定コントローラー
class Admins::Accounts::PasswordsController < Admins::ApplicationController
  before_action :redirect_if_admin_user_signed_in
  before_action :set_admin_user_by_token, only: %i[ edit update ]

  # パスワード再設定画面
  def edit
  end

  # パスワード再設定処理
  def update
    @admin_user.assign_attributes(params.expect(admin_user: [ :password, :password_confirmation ]))

    if @admin_user.save(context: :password_reset)
      redirect_to new_admin_account_session_path, notice: t("app.messages.updated")
    else
      render :edit
    end
  end

  # トークンからユーザー設定
  private def set_admin_user_by_token
    @admin_user = AdminUser.kept.find_by_password_reset_token!(params[:token])
  rescue ActiveSupport::MessageVerifier::InvalidSignature
    redirect_to new_admin_account_password_path, alert: t("app.errors.password_reset_token_error")
  end
end
