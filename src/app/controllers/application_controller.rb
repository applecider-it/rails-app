# アプリケーション共通のコントローラー
class ApplicationController < ActionController::Base
  include Pagy::Method

  # WebP画像、Webプッシュ、バッジ、インポートマップ、CSSネスティング、およびCSS `:has` に対応した、モダンブラウザのみを許可する。
  allow_browser versions: :modern

  # deviseのログイン後のパスを変更
  def after_sign_in_path_for(resource)
    # 直前に訪れたページか、指定のページを返す
    stored_location_for(resource) || case resource
                                     when AdminUser
                                      admin_path
                                     else
                                      root_path
                                     end
  end

  # deviseのログアウト後のパスを変更
  def after_sign_out_path_for(resource_or_scope)
    case resource_or_scope
    when :admin_user
      new_admin_user_session_path
    else
      new_user_session_path
    end
  end
end
