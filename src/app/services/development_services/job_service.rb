# frozen_string_literal: true

# 開発者向けページのJobテストの制御を管理
#
# ジョブの状態はキャッシュを使い管理。
# ジョブが落ちたときは、キャッシュだけ残り制御不能になるので、削除する仕組みも必要。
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
  #
  # ジョブがシステムから実行されたときに動作する処理
  def perform(user)
    Rails.logger.info "処理を開始しました"

    Rails.logger.info "ユーザー: #{user.id}"

    # return # 中断テスト用
    
    process_service = ProcessService.new(
      user,
      ->(percent) { set_percent(user, percent) }
    )

    process_service.start_process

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
