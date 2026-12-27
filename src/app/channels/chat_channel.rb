# チャットチャンネル
class ChatChannel < ApplicationCable::Channel
  # クライアントがチャンネルを購読したとき
  def subscribed
    actioncable_service = DevelopmentServices::ActioncableService.new

    @room = params[:room]

    return reject unless actioncable_service.allowed_room?(current_user, @room)

    # この部屋のブロードキャストを受信できるようにする
    stream_from actioncable_service.get_channel_id(@room)

    actioncable_service.broadcast_presence(@room, "subscribed", current_user)
  end

  # クライアントが購読解除・切断したとき
  def unsubscribed
    actioncable_service = DevelopmentServices::ActioncableService.new

    actioncable_service.broadcast_presence(@room, "unsubscribed", current_user)
  end
end
