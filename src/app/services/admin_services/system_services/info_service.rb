# frozen_string_literal: true

# 管理画面　システム的な情報管理
class AdminServices::SystemServices::InfoService
  # 管理画面用のアプリケーション情報
  def self.app_info_for_html
    routes = Rails.application.routes.url_helpers

    {
      urls: {
        # ファイルモーダル用API。管理画面とサイトでは別のURLになる
        stored_files_api_url: routes.admin_stored_files_path
      }
    }
  end
end
