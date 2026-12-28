# frozen_string_literal: true

# アプリケーション情報管理
class ApplicationServices::InfoService
  # ログインユーザーのJSONで出力可能な項目
  #
  # <meta name="app-user" で利用するハッシュを返す
  def self.meta_user(user)
    user.as_json(only: %i[id name])
  end

  # アプリケーション情報
  #
  # <meta name="app-info" で利用するハッシュを返す
  def self.meta_app_info
    {
      urls: nil,
      pusher: meta_pusher_info,
      js_debug: ENV["JS_DEBUG"] == "true"
      # admin_path_prefix: サイト側では非表示
    }
  end

  # Metaタグ用のPusher情報
  def self.meta_pusher_info
    is_pusher = Pusher.host.to_s.end_with?(".pusher.com")

    # Dockerからローカルへの接続の場合はlocalhost
    host = (Pusher.host == "host.docker.internal") ? "localhost" : Pusher.host
    tls = (Pusher.scheme == "https")
    # soketiの場合はダミーの値があればいい
    cluster = is_pusher ? Pusher.host[/\Aapi-(.+)\.pusher\.com\z/, 1] : "mt1"

    {
      key: Pusher.key,
      host: host,
      port: Pusher.port,
      tls: tls,
      cluster: cluster,
      is_pusher: is_pusher
    }
  end
  private_class_method :meta_pusher_info
end
