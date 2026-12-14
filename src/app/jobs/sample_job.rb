class SampleJob < ApplicationJob
  queue_as :default

  def perform(user)
    Rails.logger.info  "処理を開始しました"
    Rails.logger.info "ユーザー情報: #{user.inspect}"
    sleep 1
    Rails.logger.info  "処理を終了しました"
  end
end
