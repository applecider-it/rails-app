# frozen_string_literal: true

# 開発者向けページのRubyテスト管理
class DevelopmentServices::RubyService
  # テスト実行
  def test(user)
    sample_service = SampleServices::SampleService.new
    sample_service.test_exec("ruby_test")

    p('user', user)
    p('user.to_json', user.to_json)
    p('user.as_json', user.as_json)
    p('user.as_json(include: :user_tweets)', user.as_json(include: :user_tweets))

    tweet = user.user_tweets.first

    if tweet
      p('tweet', tweet)
      p('tweet.to_json(include: :user)', tweet.to_json(include: :user))
      p('tweet.as_json(include: :user)', tweet.as_json(include: :user))
    end

    redis = DataServices::RedisService.get_redis
    redis.set("redis_test", "token_value", ex: 3600)

    memory_mb = `ps -o rss= -p #{Process.pid}`.to_i / 1024.0
    Rails.logger.info "使用メモリ: #{memory_mb.round(2)} MB"
  end
end
