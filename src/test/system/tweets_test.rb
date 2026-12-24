require "application_system_test_case"

class TweetsTest < ApplicationSystemTestCase
  setup do
    @user = users(:one)
    sign_in_as(@user)
  end

  test "visiting the index" do
    visit tweets_url
    assert_selector "h2", text: "ツイート"    

    # 一覧の表示を待つ（JSの準備完了の目印）
    assert_text "MyText"

    take_screenshot
  end
end
