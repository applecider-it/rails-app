# Post管理コントローラー
class Admins::PostsController < Admins::ApplicationController
  before_action :authenticate_admin_user!
  before_action :set_post, only: %i[ edit update destroy ]

  # 一覧画面
  def index
    list_service = AdminServices::PostServices::ListService.new
    csv_service = AdminServices::PostServices::CsvService.new

    @keyword = params[:keyword]

    posts = list_service.get_list(@keyword)
    if request.format.symbol != :csv
      @pagy, @posts = pagy(:offset, posts, limit: 3)
    end

    respond_to do |format|
      format.html { render }
      format.csv {
        ret = csv_service.generate_csv(posts)
        send_data(
          ret[:csv],
          filename: ret[:filename],
          type: ret[:type]
        )
      }
    end
  end

  # 新規作成画面
  def new
    @post = Post.new
  end

  # 更新画面
  def edit
  end

  # 新規作成処理
  def create
    @post = Post.new(post_params)

    if @post.valid?
      # エラーがないとき

      @post.save!

      redirect_to edit_admin_post_path(@post), notice: t("app.messages.created")
    else
      # エラーがあるとき

      render :new, status: :unprocessable_content
    end
  end

  # 更新処理
  def update
    @post.assign_attributes(post_params)

    if @post.valid?
      # エラーがないとき

      @post.save!

      redirect_to edit_admin_post_path(@post), notice: t("app.messages.updated"), status: :see_other
    else
      # エラーがあるとき

      render :edit, status: :unprocessable_content
    end
  end

  # 削除処理
  def destroy
    @post.destroy!

    redirect_to admin_posts_path, notice: t("app.messages.destroyed"), status: :see_other
  end

  # カレントデータの取得
  private def set_post
    @post = Post.find(params.expect(:id))
  end

  # 変更可能な項目だけを絞り込む
  private def post_params
    params.expect(post: [ :title, :body, :active, :published_at ])
  end
end
