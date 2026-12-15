require "test_helper"

class Admin::HomeControllerTest < ActionDispatch::IntegrationTest
  setup do
    @admin_user = admin_users(:one)
    sign_in @admin_user
  end

  test "should get index" do
    get admin_url
    assert_response :success
  end
end
