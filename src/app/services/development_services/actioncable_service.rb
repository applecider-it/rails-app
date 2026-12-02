# frozen_string_literal: true

require 'redis'

# 開発者向けページのActionCable管理
class DevelopmentServices::ActioncableService
  # ブロードキャスト
  def broadcast(room, message, user)
    channel_id = "chat_channel.#{room}"
    p("store_ac channel_id", channel_id)
    ActionCable.server.broadcast(
      channel_id,
      {
        type: "message",
        data: {
          message: message,
          user: {
            id: user.id,
            name: user.name,
          }
        }
      }
    )
  end
end
