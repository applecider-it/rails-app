require "test_helper"

require "capybara/selenium/driver"
require "capybara/selenium/driver_specializations/chrome_driver"

# Capybara 3.40.0 は origin "*" で storage を消そうとするが、Chrome 158 以降は拒否する。
# Capybara の修正版が出たら削除する。 https://github.com/teamcapybara/capybara/issues/2865
module ClearStorageWithoutWildcardOrigin
  def execute_cdp(cmd, params = {})
    return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    types = params[:storageTypes].to_s.split(",")
    super("Network.clearBrowserCookies") if types.delete("cookies")

    origin = Capybara.current_session.server&.base_url
    super(cmd, params.merge(origin: origin, storageTypes: types.join(","))) if origin && types.any?
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ClearStorageWithoutWildcardOrigin)

class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :selenium, using: :headless_chrome, screen_size: [ 1400, 1400 ]

  # Devise 用のログイン・ログアウト用ヘルパーメソッドを使えるようにする
  include Warden::Test::Helpers
end
