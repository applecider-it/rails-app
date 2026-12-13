# frozen_string_literal: true

require "redis"

# 開発者向けページのActionCable管理
class DevelopmentServices::ActioncableService
  # チャンネルID
  def self.get_channel_id(room) = "chat_channel.#{room}"

  # ブロードキャスト
  def broadcast(room, message, user)
    channel_id = self.class.get_channel_id(room)
    p("store_ac channel_id", channel_id)
    ActionCable.server.broadcast(
      channel_id,
      {
        type: "message",
        data: {
          message: message,
          user: {
            id: user.id,
            name: user.name
          }
        }
      }
    )
  end

  # 存在確認のブロードキャスト
  def broadcast_stay(room, user)
    channel_id = self.class.get_channel_id(room)
    p("store_ac channel_id", channel_id)
    ActionCable.server.broadcast(
      channel_id,
      {
        type: "stay",
        data: {
          id: user.id,
          name: user.name
        }
      }
    )
  end
end
