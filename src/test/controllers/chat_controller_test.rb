require "test_helper"

class ChatControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one) # fixturesなどで用意されているユーザー

    sign_in_as @user
  end

  test "should get top" do
    get chat_url
    assert_response :success
  end
end
