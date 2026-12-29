# 管理者認証管理
class AuthServices::AdminUserAuthService < AuthServices::BaseService
  # コンストラクタ
  def initialize
    routes = Rails.application.routes.url_helpers

    # URL情報
    @fallback_path = routes.admin_path
    @login_path = routes.new_admin_account_session_path

    set_session_key(:app_admin_user)
  end

  protected def find_valid_user(user_id)
    AdminUser.kept.find_by(id: user_id)
  end
end
