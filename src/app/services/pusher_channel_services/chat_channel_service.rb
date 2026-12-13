# frozen_string_literal: true

class PusherChannelServices::ChatChannelService
  # ベースのチャンネルID
  def base_channel_id = ChatServices::PusherService.new.base_channel_id

  # 権限確認
  def check_authenticate(user, room)
    p("PusherChannelServices::ChatChannelService::check_authenticate user", user)
    p("PusherChannelServices::ChatChannelService::check_authenticate room", room)

    authenticate_service = ChatServices::AuthenticateService.new
    authenticate_service.check_authenticate(user, room)
  end
end
