# frozen_string_literal: true

# 開発者向けページのActionCable管理
#
# ActionCableはPusherみたいにユーザー一覧が取得できないけど、内部的には管理されているので、この手順で対応している。
#
# 1. 新規ユーザー: 接続ブロードキャスト
# 2. 既存ユーザー: 接続ブロードキャスト受信 -> 存在確認API -> 存在確認のブロードキャスト
# 3. 新規、既存ユーザー: 存在確認のブロードキャスト受信 -> 存在しないユーザーの場合はユーザー一覧に追加
class DevelopmentServices::ActioncableService
  # チャンネルID
  def get_channel_id(room) = "chat_channel.#{room}"

  # 入室できるか判断
  def allowed_room?(current_user, room)
    Rails.logger.info "入室できるか判断 room: #{room}, current_user: #{current_user.inspect}"
    # false
    true
  end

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
