# frozen_string_literal: true

# 開発者向けページのJobテストのジョブの実際のプロセスを管理
class DevelopmentServices::JobService::ProcessService
  # コンストラクタ
  def initialize(user, set_state)
    @user = user
    @set_state = set_state
  end

  # 開始
  def start_process
    task_cnt = 10
    task_cnt.times do |i|
      cursor = (i + 1)
      sleep 1
      @set_state.({
        cursor: cursor,
        total: task_cnt
      })
      Rails.logger.info "i: #{i}, #{cursor} / #{task_cnt}, user.id: #{@user.id}"
    end
  end
end
