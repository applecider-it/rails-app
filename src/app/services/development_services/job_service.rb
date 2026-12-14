# frozen_string_literal: true

# 開発者向けページのJobテスト管理
class DevelopmentServices::JobService
  # 状態確認用キャッシュのキー
  def cache_key(user) = "DevelopmentServices::JobService::#{user.id}"

  # 開始
  def start_job(user)
    ret = check_job(user)
    if ret[:start]
      set_percent(user, 0)

      SampleJob.perform_later(user)

      true
    else
      false
    end
  end

  # 状態確認
  def check_job(user)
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
      # ジョブが途中で落ちて状態確認用キャッシュだけ残っている状態

      data = JSON.parse(json)

      Rails.logger.info "状態確認用キャッシュ: #{data.inspect}"

      percent = data["percent"]

      # 100%以上になったら終了
      if percent >= 100
        delete_job(user)
        start = true
      end
    else
      # Jsonがないとき
      #
      # ジョブが起動していない
      # 状態確認用キャッシュだけ消えている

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

    Rails.logger.info "ユーザー: #{user.id}"

    task_cnt.times do |i|
      sleep 1
      percent = (i + 1) * 100 / task_cnt
      set_percent(user, percent)
      Rails.logger.info "i: #{i}, percent: #{percent}"

      # return # 中断テスト用
    end

    Rails.logger.info "処理を終了しました"
    set_percent(user, 100)
  end

  # 削除
  def delete_job(user)
    Rails.cache.delete(cache_key(user))
  end

  # パーセント更新
  private def set_percent(user, percent)
    Rails.cache.write(cache_key(user), {
      percent: percent
    }.to_json)
  end
end
