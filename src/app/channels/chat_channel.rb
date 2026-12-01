# チャットチャンネル
class ChatChannel < ApplicationCable::Channel
  # ActionCable のストリーム名（部屋ごとに分ける）
  private def stream_name = "chat_channel.#{@room}"

  # クライアントがチャンネルを購読したときに呼ばれる
  def subscribed
    # 接続時に渡された部屋名（例: consumer.subscriptions.create({ channel: "ChatChannel", room: "abc" })）
    @room = params[:room]

    # この部屋のブロードキャストを受信できるようにする
    stream_from stream_name

    # 「入室」を全員に通知する
    broadcast_presence("subscribed")
  end

  # クライアントが購読解除・切断したときに呼ばれる
  def unsubscribed
    broadcast_presence("unsubscribed")
  end

  # 入退室イベントを部屋の全員に配信する
  # type: "subscribed" または "unsubscribed"
  private def broadcast_presence(type)
    ActionCable.server.broadcast(
      stream_name,
      {
        type: type,
        data: user_payload(current_user),
      }
    )
  end

  # クライアントに渡すユーザー情報
  private def user_payload(user)
    {
      id: user.id,
      name: user.name,
      email: user.email,
    }
  end
end