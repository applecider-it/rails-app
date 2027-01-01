require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Myapp
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w[assets tasks])

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")

    # デフォルト言語を日本語に設定
    config.i18n.default_locale = :ja

    # アプリケーション全体のタイムゾーン
    config.time_zone = "Tokyo"

    # DBに保存する時のタイムゾーン
    config.active_record.default_timezone = :utc
    # config.active_record.default_timezone = :local

    # アプリケーション独自の設定

    # お知らせでnewを表示する日数
    config.x.info_new_days = 3

    # 管理画面のプレフィックス
    config.x.admin_path_prefix = "/admin_secret"

    # お問い合わせの送信先メールアドレス
    config.x.inquiry_email_address = "inquiry@example.com"
  end
end
