# frozen_string_literal: true

# HTML管理
class DataServices::HtmlService
  # 管理画面用のアプリケーション情報
  def self.app_info_for_html_admin
    routes = Rails.application.routes.url_helpers

    {
      urls: {
        stored_files_api_url: routes.admin_stored_files_path
      }
    }
  end
end
