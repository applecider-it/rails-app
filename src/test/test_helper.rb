ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    fixtures :all

    # Add more helper methods to be used by all tests here...
  end
end

class ActionDispatch::IntegrationTest
  # ログイン処理を呼んで session[:app_user_id] をセットする
  def sign_in_as(user, password: "password")
    post account_session_url, params: { email_address: user.email_address, password: password }
    assert_equal user.id, session[:app_user_id]
  end

  def sign_out
    delete account_session_url
  end
end
