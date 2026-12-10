# frozen_string_literal: true

# 管理画面　システム的な情報管理
class AdminServices::SystemServices::InfoService
  # 管理画面用のアプリケーション情報
  #
  # <meta name="app-info" で利用するハッシュを返す
  def self.meta_info
    routes = Rails.application.routes.url_helpers

    {
      urls: {
        # ファイルモーダル用API。管理画面とサイトでは別のURLになる
        stored_files_index: routes.admin_stored_files_path
      },
      pusher: nil,
    }
  end
end
