# frozen_string_literal: true

# 管理画面　ユーザーツイート一覧関連管理
class AdminServices::UserServices::TweetServices::ListService
  # ユーザーのツイート一覧取得
  def get_list(user, page)
    user.user_tweets
      .order(id: :desc)
      .page(page)
      .per(5)
  end
end
