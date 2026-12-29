# アプリケーション共通のコントローラー
class ApplicationController < ActionController::Base
  include Pagy::Method

  # WebP画像、Webプッシュ、バッジ、インポートマップ、CSSネスティング、およびCSS `:has` に対応した、モダンブラウザのみを許可する。
  allow_browser versions: :modern

  before_action :app_initialize
  helper_method :current_user

  # 共通の初期化処理
  protected def app_initialize
    @app_auth = AuthServices::AuthService.new(
      model: User,
      session: session,
      request_path: request.fullpath,
      request_method: request.request_method,
      fallback_path: root_path,
      login_path: new_account_session_path,
      session_key_prefix: :app_user,
      use_confirm: true
    )
  end

  # ログイン中のユーザー
  protected def current_user
    @app_auth.current_user
  end

  # ユーザーログイン必須にする
  protected def authenticate_user!
    ret = @app_auth.check_auth
    redirect_to ret if ret
  end

  # ユーザー非ログイン必須にする
  protected def app_redirect_if_signed_in
    ret = @app_auth.check_unauth
    redirect_to ret if ret
  end
end
