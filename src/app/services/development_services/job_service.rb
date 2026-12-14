# frozen_string_literal: true

# 開発者向けページのJobテスト管理
class DevelopmentServices::JobService
  # キャッシュのキー
  def cache_key(user) = "DevelopmentServices::JobService::#{user.id}"

  # 開始
  def start(user)
    percent(user, 0)

    SampleJob.perform_later(user)
  end

  # パーセント更新
  def percent(user, percent)
    Rails.cache.write(cache_key(user), {
      percent: percent
    }.to_json)
  end

  # 状態確認
  def check(user)
    json = Rails.cache.read(cache_key(user))

    # 開始フラグ trueの場合は、開始していい状態
    start = false
    # 経過パーセント
    # Jsonがないときは、0
    percent = 0

    if json
      # Jsonがあるとき
      #
      # ジョブが実行中
      # ジョブが途中で落ちてRedisだけ残っている状態

      data = JSON.parse(json)

      Rails.logger.info "Redis: #{data.inspect}"

      percent = data["percent"]

      # 100%以上になったら終了
      if percent >= 100
        Rails.cache.delete(cache_key(user))
        start = true
      end
    else
      # Jsonがないとき
      #
      # ジョブが起動していない
      # 経過観察用キャッシュだけ消えている

      start = true
    end

    {
      start: start,
      percent: percent
    }
  end

  # ジョブの実行
  def perform(user)
    percent = 0
    task_cnt = 10

    Rails.logger.info "処理を開始しました"

    Rails.logger.info "ユーザー情報: #{user.inspect}"

    task_cnt.times do |i|
      sleep 1
      percent = (i + 1) * 100 / task_cnt
      percent(user, percent)
      Rails.logger.info "i: #{i}, percent: #{percent}"
    end

    Rails.logger.info "処理を終了しました"
    percent(user, 100)
  end
end
