# JSツイート管理コントローラー
# 
# ドキュメント
# /documents/features/tweet.md
class TweetsJsController < ApplicationController
  before_action :authenticate_user!
  wrap_parameters false

  def index
    @user = current_user
  end

  # 一覧取得
  def list
    list_service = TweetServices::ListService.new

    #sleep 3 # JS動作確認用

    page = params[:page]
    keyword = params[:keyword]
    @tweets = list_service.get_list page, keyword

    render json: {
      tweets: @tweets.as_json(
        only: UserTweet.public_json_attributes,
        include: {
          user: { only: User.public_json_attributes }
        }
      ),
      pagination_meta: DataServices::PaginationService.pagination_meta(@tweets),
    }
  end

  # 新規作成処理
  def create
    @tweet = UserTweet.new(tweet_params)
    @tweet.user = current_user

    if @tweet.valid?
      # エラーがないとき

      @tweet.save

      render json: {status: true}
    else
      # エラーがあるとき
      
      render json: {errors: @tweet.errors}, status: :unprocessable_entity
    end
  end

  # 変更可能な項目だけを絞り込む
  private def tweet_params
    params.permit(:content)
  end
end
