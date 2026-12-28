# Post管理コントローラー
class PostsController < ApplicationController
  before_action :set_post, only: %i[ show ]

  # 一覧画面
  def index
    list_service = PostServices::ListService.new

    posts = list_service.get_list

    @pagy, @posts = pagy(:offset, posts, limit: 3)
  end

  # 詳細画面
  def show
  end

  # カレントデータの取得
  private def set_post
    list_service = PostServices::ListService.new
    @post = list_service.find_one(params.expect(:id))
  end
end
