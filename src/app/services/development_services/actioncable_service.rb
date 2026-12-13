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

  # メッセージをブロードキャスト
  def broadcast_message(room, message, user)
    broadcast(
      room,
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
    broadcast(
      room,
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
    broadcast(
      room,
      {
        type: type,
        data: chat_user(user)
      }
    )
  end

  # ブロードキャスト
  private def broadcast(room, data)
    channel_id = get_channel_id(room)
    p("chat broadcast channel_id", channel_id)
    ActionCable.server.broadcast(
      channel_id,
      data
    )
  end
end
