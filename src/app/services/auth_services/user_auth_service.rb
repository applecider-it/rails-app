# ユーザー認証管理
class AuthServices::UserAuthService < AuthServices::BaseService
  # コンストラクタ
  def initialize
    routes = Rails.application.routes.url_helpers

    # URL情報
    @fallback_path = routes.root_path
    @login_path = routes.new_account_session_path

    set_session_key(:app_user)
  end

  protected def find_valid_user(user_id)
    User.kept.confirmed.find_by(id: user_id)
  end
end
