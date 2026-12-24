# アプリケーション共通のコントローラー
class ApplicationController < ActionController::Base
  include Pagy::Method

  # WebP画像、Webプッシュ、バッジ、インポートマップ、CSSネスティング、およびCSS `:has` に対応した、モダンブラウザのみを許可する。
  allow_browser versions: :modern

  before_action :app_initialize
  helper_method :current_user

  # 共通の初期化処理
  def app_initialize
    @app_auth = AuthServices::AuthService.new(
      User,
      session,
      request.url,
      root_url,
      new_account_session_path,
      :app_user
    )
  end

  # ユーザーログイン必須にする
  def authenticate_user!
    ret = @app_auth.check_auth
    redirect_to ret if ret
  end

  # ユーザー非ログイン必須にする
  def unauthenticate_user!
    ret = @app_auth.check_unauth
    redirect_to ret if ret
  end

  # ログイン中のユーザー
  def current_user
    @app_auth.current_user
  end
end
