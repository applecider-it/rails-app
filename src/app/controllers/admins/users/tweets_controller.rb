# ユーザーツイート管理コントローラー
class Admins::Users::TweetsController < Admins::ApplicationController
  before_action :set_user

  # 一覧画面
  def index
    list_service = AdminServices::UserServices::TweetServices::ListService.new

    tweets = list_service.get_list(@user)
    @pagy, @tweets = pagy(:offset, tweets, limit: 3)
    # @pagy, @tweets = pagy(:offset, tweets, limit: 3, compact: true, slots: 3, page_key: "tweets_page") # pagy動作確認
  end

  # カレントデータの取得
  private def set_user
    @user = User.find(params.expect(:user_id))
  end
end
