# frozen_string_literal: true

# 開発者向けページのJobテストのジョブの実際のプロセスを管理
class DevelopmentServices::JobService::ProcessService
  # コンストラクタ
  def initialize(user, set_percent)
    @user = user
    @set_percent = set_percent
  end

  # 開始
  def start_process
    task_cnt = 10
    task_cnt.times do |i|
      sleep 1
      percent = (i + 1) * 100 / task_cnt
      @set_percent.(percent)
      Rails.logger.info "i: #{i}, percent: #{percent}, user.id: #{@user.id}"
    end
  end
end
