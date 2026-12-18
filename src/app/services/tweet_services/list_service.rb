# frozen_string_literal: true

# ツイートの一覧関連管理
class TweetServices::ListService
  # 一覧用のオブジェクト
  def get_list(keyword)
    UserTweet
      .kept
      # .discarded
      # .with_discarded
      .includes(:user)
      .order(id: :desc)
      .search_by_keyword(keyword)
  end
end
