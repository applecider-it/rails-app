# frozen_string_literal: true

# 管理画面　アプリケーション情報管理
class AdminServices::ApplicationServices::InfoService
  # ログイン管理者ユーザーのJSONで出力可能な項目
  #
  # <meta name="app-admin-user" で利用するハッシュを返す
  def self.meta_admin_user(admin_user)
    admin_user.as_json(only: %i[id name])
      .merge(is_superuser: admin_user.superuser?)
  end

  # 管理画面用のアプリケーション情報
  #
  # <meta name="app-info" で利用するハッシュを返す
  def self.meta_app_info
    routes = Rails.application.routes.url_helpers

    {
      urls: {
        # ファイルモーダル用API。管理画面とサイトでは別のURLになる
        stored_files: routes.admin_stored_files_path
      },
      pusher: nil,
      js_debug: ENV["JS_DEBUG"] == "true",
      admin_path_prefix: Rails.application.config.x.admin_path_prefix
    }
  end
end
