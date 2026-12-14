class SampleJob < ApplicationJob
  queue_as :default

  def perform(user)
    job_service = DevelopmentServices::JobService.new

    job_service.perform(user)
  end
end
