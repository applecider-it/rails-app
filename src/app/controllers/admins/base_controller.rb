# 管理画面用ベースコントローラー
class Admins::BaseController < ActionController::Base
  include Pagy::Method

  # WebP画像、Webプッシュ、バッジ、インポートマップ、CSSネスティング、およびCSS `:has` に対応した、モダンブラウザのみを許可する。
  allow_browser versions: :modern

  layout "admins/layouts/application"

  before_action :app_initialize
  helper_method :current_admin_user

  # 共通の初期化処理
  def app_initialize
    @app_admin_auth = AuthServices::AuthService.new(
      AdminUser,
      session,
      request.url,
      admin_url,
      new_admin_account_session_path,
      :app_admin_user
    )
  end

  # 管理者ログイン必須にする
  def authenticate_admin_user!
    ret = @app_admin_auth.check_auth
    redirect_to ret if ret
  end

  # 管理者非ログイン必須にする
  def unauthenticate_admin_user!
    ret = @app_admin_auth.check_unauth
    redirect_to ret if ret
  end

  # ログイン中の管理者
  def current_admin_user
    @app_admin_auth.current_user
  end

  # スーパーユーザーを要求
  protected def app_admin_require_superuser!
    head :forbidden unless current_admin_user.superuser?
  end
end
