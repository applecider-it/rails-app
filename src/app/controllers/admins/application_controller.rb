# 管理画面用ベースコントローラー
class Admins::ApplicationController < ActionController::Base
  include Pagy::Method

  # WebP画像、Webプッシュ、バッジ、インポートマップ、CSSネスティング、およびCSS `:has` に対応した、モダンブラウザのみを許可する。
  allow_browser versions: :modern

  layout "admins/layouts/application"

  before_action :app_admin_initialize
  helper_method :current_admin_user

  # 共通の初期化処理
  protected def app_admin_initialize
    @app_admin_auth = AuthServices::AuthService.new(
      model: AdminUser,
      session: session,
      request_path: request.fullpath,
      request_method: request.request_method,
      fallback_path: admin_path,
      login_path: new_admin_account_session_path,
      session_key_prefix: :app_admin_user
    )
  end

  # ログイン中の管理者
  protected def current_admin_user
    @app_admin_auth.current_user
  end

  # 管理者ログイン必須にする
  protected def authenticate_admin_user!
    ret = @app_admin_auth.check_auth
    redirect_to ret if ret
  end

  # 管理者非ログイン必須にする
  protected def app_admin_redirect_if_signed_in
    ret = @app_admin_auth.check_unauth
    redirect_to ret if ret
  end

  # スーパーユーザーを要求
  protected def app_admin_require_superuser!
    head :forbidden unless current_admin_user.superuser?
  end
end
