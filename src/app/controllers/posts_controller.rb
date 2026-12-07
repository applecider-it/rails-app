# Post管理コントローラー
class PostsController < ApplicationController
  before_action :set_post, only: %i[ show ]

  # 一覧画面
  def index
    page = params[:page]

    @posts = Post.all
      .order(id: :desc)
      .page(page)
      .per(3)
  end

  # 詳細画面
  def show
  end

  # カレントデータの取得
  private def set_post
    @post = Post.find(params.expect(:id))
  end
end
