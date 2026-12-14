class SampleJob < ApplicationJob
  queue_as :default

  def perform(user)
    job_service = DevelopmentServices::JobService.new

    percent = 0
    task_cnt = 10

    Rails.logger.info  "処理を開始しました"

    Rails.logger.info "ユーザー情報: #{user.inspect}"

    task_cnt.times do |i|
      sleep 1
      percent = (i + 1) * 100 / task_cnt
      job_service.percent(user, percent)
      Rails.logger.info  "i: #{i}, percent: #{percent}"
    end

    Rails.logger.info  "処理を終了しました"
    job_service.percent(user, 100)
  end
end
