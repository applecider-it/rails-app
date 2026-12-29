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
    if ret[:can_begin]
      set_state(user, :begin)

      SampleJob.perform_later(user)

      true
    else
      false
    end
  end

  # 状態確認
  def check_job(user)
    json = Rails.cache.read(cache_key(user))

    info = nil
    type = nil

    if json
      # Jsonがあるとき
      #
      # ジョブが実行中
      # ジョブが途中で落ちて状態確認用キャッシュだけ残っている状態

      data = JSON.parse(json)

      Rails.logger.info "状態確認用キャッシュ: #{data.inspect}"

      type = data["type"]
      info = data["info"]

      if type == "end"
        delete_job(user)
      end
    else
      # Jsonがないとき
      #
      # ジョブが起動していない
      # 状態確認用キャッシュだけ消えている

      type = "none"
    end

    {
      info: info,
      type: type,
      can_begin: ["none", "end"].include?(type)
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
      ->(info) { set_state(user, :process, info) }
    )

    process_service.start_process

    Rails.logger.info "処理を終了しました"
    set_state(user, :end)
  end

  # 削除
  def delete_job(user)
    Rails.cache.delete(cache_key(user))
  end

  # 状態更新
  # 
  # type: begin, process, end
  private def set_state(user, type, info = nil)
    Rails.cache.write(cache_key(user), {
      type: type,
      info: info
    }.to_json)
  end
end
