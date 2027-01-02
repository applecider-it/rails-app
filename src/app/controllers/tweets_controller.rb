# ツイート管理コントローラー
#
# ドキュメント
# /documents/features/tweet.md
class TweetsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_tweet, only: %i[ update destroy ]

  # 警告を表示させないための措置
  wrap_parameters false

  # ツイート画面
  def top
  end

  # 一覧取得
  def index
    list_service = TweetServices::ListService.new
    json_service = TweetServices::JsonService.new

    keyword = params[:keyword]
    tweets = list_service.get_list keyword
    @pagy, @tweets = pagy(:offset, tweets, limit: 5)

    # sleep 1 # JS動作確認用

    render json: {
      tweets: json_service.to_list_json(@tweets),
      pagination_meta: DataServices::PaginationService.pagination_meta(@pagy)
    }
  end

  # 新規作成処理
  def create
    @tweet = UserTweet.new(tweet_params)
    @tweet.user = current_user

    # sleep 1 # JS動作確認用

    if @tweet.valid?
      # エラーがないとき

      @tweet.save!

      render json: { status: true }
    else
      # エラーがあるとき

      render json: { errors: @tweet.errors }, status: :unprocessable_entity
    end
  end

  # 更新処理
  def update
    @tweet.assign_attributes(tweet_params)

    if @tweet.valid?
      # エラーがないとき

      @tweet.save!

      render json: { status: true }
    else
      # エラーがあるとき

      render json: { errors: @tweet.errors }, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    @tweet.discard!

    render json: { status: true }
  end

  # カレントデータの取得
  private def set_tweet
    @tweet = current_user.tweets.kept.find(params.expect(:id))
  end

  # 変更可能な項目だけを絞り込む
  private def tweet_params
    # sliceがないと警告が出る
    params.slice(:content).permit(:content)
  end
end
