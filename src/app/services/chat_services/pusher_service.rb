# frozen_string_literal: true

# チャットのPusher管理
class ChatServices::PusherService
  # ベースのチャンネルID
  def base_channel_id
    "presence-rails-chat-channel"
  end

  # チャンネルID
  private def get_channel_id(room)
    "#{base_channel_id}#{WebsocketServices::PusherService.delimiter_string}#{room}"
  end

  # ブロードキャスト
  def broadcast(room, message, user)
    channel_id = get_channel_id(room)
    p("ChatServices::PusherService::broadcast channel_id", channel_id)

    authenticate_service = ChatServices::AuthenticateService.new

    raise ArgumentError, "チャットブロードキャスト権限エラー" unless authenticate_service.check_authenticate(user, room)

    Pusher.trigger(
      channel_id,
      "new-message",
      {
        message: message,
        user: {
          id: user.id,
          name: user.name
        }
      }
    )
  end
end
