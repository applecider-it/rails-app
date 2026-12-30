require "test_helper"

class TweetsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    sign_in_as @user
  end

  test "should get top" do
    get tweet_url
    assert_response :success
  end

  test "should get index" do
    get tweets_url
    assert_response :success
  end
end
