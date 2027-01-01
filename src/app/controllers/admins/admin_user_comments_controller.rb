# 管理者コメント管理コントローラー
class Admins::AdminUserCommentsController < Admins::ApplicationController
  before_action :authenticate_admin_user!
  before_action :set_comment, only: %i[ update destroy ]
  wrap_parameters false

  # 一覧取得
  def index
    list_service = AdminServices::AdminUserCommentServices::ListService.new
    json_service = AdminServices::AdminUserCommentServices::JsonService.new

    comments = list_service.get_list params[:target_id]
    @pagy, @comments = pagy(:offset, comments, limit: 5)

    # sleep 1 # JS動作確認用

    render json: {
      comments: json_service.to_list_json(@comments),
      pagination_meta: DataServices::PaginationService.pagination_meta(@pagy)
    }
  end

  # 新規作成処理
  def create
    @comment = AdminUserComment.new(comment_params)
    @comment.admin_user = current_admin_user

    # sleep 1 # JS動作確認用

    if @comment.valid?
      # エラーがないとき

      @comment.save!

      render json: { status: true }
    else
      # エラーがあるとき

      render json: { errors: @comment.errors }, status: :unprocessable_entity
    end
  end

  # 更新処理
  def update
    @comment.assign_attributes(comment_params_update)

    if @comment.valid?
      # エラーがないとき

      @comment.save!

      render json: { status: true }
    else
      # エラーがあるとき

      render json: { errors: @comment.errors }, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    @comment.discard!

    render json: { status: true }
  end

  # カレントデータの取得
  private def set_comment
    comment = AdminUserComment.kept.find(params.expect(:id))
    if comment.admin_user.id != current_admin_user.id &&
      !current_admin_user.superuser?
      raise ActionController::RoutingError, "Not Found"
    end
    @comment = comment
  end

  # 変更可能な項目だけを絞り込む
  private def comment_params
    params.permit(:content, :target_id)
  end
  private def comment_params_update
    params.permit(:content)
  end
end
