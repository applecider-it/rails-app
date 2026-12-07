# Post管理コントローラー
class PostsController < ApplicationController
  before_action :set_post, only: %i[ show ]

  # 一覧画面
  def index
    list_service = PostServices::ListService.new

    page = params[:page]

    @posts = list_service.get_list(page)
  end

  # 詳細画面
  def show
  end

  # カレントデータの取得
  private def set_post
    @post = Post.find(params.expect(:id))
  end
end
