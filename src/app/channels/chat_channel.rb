# チャットチャンネル
class ChatChannel < ApplicationCable::Channel
  # ActionCable のストリーム名
  private def stream_name = DevelopmentServices::ActioncableService.get_channel_id(@room)

  # クライアントがチャンネルを購読したとき
  def subscribed
    @room = params[:room]

    # この部屋のブロードキャストを受信できるようにする
    stream_from stream_name

    broadcast_presence("subscribed")
  end

  # クライアントが購読解除・切断したとき
  def unsubscribed
    broadcast_presence("unsubscribed")
  end

  # 入退室イベントを部屋の全員に配信
  #
  # type: "subscribed" または "unsubscribed"
  private def broadcast_presence(type)
    user = current_user
    ActionCable.server.broadcast(
      stream_name,
      {
        type: type,
        data: {
          id: user.id,
          name: user.name
        }
      }
    )
  end
end
