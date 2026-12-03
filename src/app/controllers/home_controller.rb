# ホームコントローラー
# 
# 細かい機能をいろいろ配置している
class HomeController < ApplicationController
  before_action :authenticate_user!, only: [:pusher_auth]

  def index
  end

  # お知らせページなど
  def info
    info_service = InfoServices::InfoService.new

    page = params[:page]

    @infos = info_service.get_infos(page)
  end

  # Pusherの認証
  def pusher_auth
    pusher_service = WebsocketServices::PusherService.new
    response = pusher_service.authenticate(
      params[:channel_name], params[:socket_id], current_user
    )

    if response
      render json: response
    else
      head :forbidden
    end
  end

  # 各種ページ
  def content
    slug = params[:slug]
    contents = [
      "product1",
    ]

    raise ActionController::RoutingError, "Not Found" unless contents.include?(slug)

    render "content/#{slug}"
  end

  # アプリの開始画面
  def appli_start
    render layout: 'blank'
  end
end
