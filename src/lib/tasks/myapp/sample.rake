namespace :myapp do
  namespace :sample do
    desc "サンプルタスク"
    task sample_task: :environment do
      Rails.logger.info "サンプルタスク開始"
    end
  end
end
