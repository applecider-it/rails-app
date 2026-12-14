if Rails.env.development?
  require "sidekiq/web"

  # 開発環境用ジョブ管理用ベーシック認証
  Sidekiq::Web.use Rack::Auth::Basic do |username, password|
    expected_user = ENV.fetch("SIDEKIQ_WEB_USERNAME", "admin")
    expected_pass = ENV.fetch("SIDEKIQ_WEB_PASSWORD", "secret")

    user_ok = ActiveSupport::SecurityUtils.secure_compare(
      ::Digest::SHA256.hexdigest(username.to_s),
      ::Digest::SHA256.hexdigest(expected_user)
    )
    pass_ok = ActiveSupport::SecurityUtils.secure_compare(
      ::Digest::SHA256.hexdigest(password.to_s),
      ::Digest::SHA256.hexdigest(expected_pass)
    )
    user_ok & pass_ok
  end

  Sidekiq.configure_server do |config|
    config.redis = { url: ENV.fetch("REDIS_URL", "redis://localhost:6379/1") }
  end

  Sidekiq.configure_client do |config|
    config.redis = { url: ENV.fetch("REDIS_URL", "redis://localhost:6379/1") }
  end
end
