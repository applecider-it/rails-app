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
    is_pusher = Pusher.host.to_s.end_with?(".pusher.com")

    {
      key: Pusher.key,
      host: ENV.fetch("PUSHER_CLIENT_HOST", Pusher.host), # PUSHER_CLIENT_HOSTはローカルDockerで試すときに必要
      port: ENV.fetch("PUSHER_CLIENT_PORT", Pusher.port), # PUSHER_CLIENT_PORTはローカルDockerで試すときに必要
      tls: (Pusher.scheme == "https"),
      cluster: is_pusher ? Pusher.host[/\Aapi-(.+)\.pusher\.com\z/, 1] : "mt1",
      is_pusher: is_pusher
    }
  end
  private_class_method :pusher_info
end
