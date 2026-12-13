# frozen_string_literal: true

# 開発者向けページのActionCable管理
class DevelopmentServices::ActioncableService
  # チャンネルID
  def get_channel_id(room) = "chat_channel.#{room}"

  # チャットユーザー
  def chat_user(user) = {
    id: user.id,
    name: user.name
  }

  # ブロードキャスト
  def broadcast(room, message, user)
    channel_id = get_channel_id(room)
    p("store_ac channel_id", channel_id)
    ActionCable.server.broadcast(
      channel_id,
      {
        type: "message",
        data: {
          message: message,
          user: chat_user(user)
        }
      }
    )
  end

  # 存在確認のブロードキャスト
  def broadcast_stay(room, user)
    channel_id = get_channel_id(room)
    p("store_ac channel_id", channel_id)
    ActionCable.server.broadcast(
      channel_id,
      {
        type: "stay",
        data: chat_user(user)
      }
    )
  end

  # 入退室イベントを部屋の全員に配信
  #
  # type: "subscribed" または "unsubscribed"
  def broadcast_presence(room, type, user)
    channel_id = get_channel_id(room)
    p("store_ac channel_id", channel_id)
    ActionCable.server.broadcast(
      channel_id,
      {
        type: type,
        data: chat_user(user)
      }
    )
  end
end
