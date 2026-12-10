# frozen_string_literal: true

# システム的な情報管理
class SystemServices::InfoService
  # アプリケーション情報
  #
  # <meta name="app-info" で利用するハッシュを返す
  def self.meta_info
    {
      urls: {
        # ファイルモーダル用API。管理画面とサイトでは別のURLになる
        stored_files_index: nil
      },
      pusher: pusher_info
    }
  end

  # Pusher情報
  def self.pusher_info
    {
      key: Pusher.key,
      host: ENV.fetch("PUSHER_CLIENT_HOST", Pusher.host),
      port: ENV.fetch("PUSHER_CLIENT_PORT", Pusher.port),
      tls: (Pusher.scheme == "https"),
      cluster: ENV.fetch("PUSHER_CLUSTER", "mt1"),
    }
  end
  private_class_method :pusher_info
end
