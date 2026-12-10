# frozen_string_literal: true

# ツイートのJSON関連管理
class TweetServices::JsonService
  # 一覧をJSONに変換
  def to_list_json(tweets)
    tweets.as_json(
      only: %i[id content created_at],
      include: {
        user: { only: %i[id name] }
      }
    )
  end
end
