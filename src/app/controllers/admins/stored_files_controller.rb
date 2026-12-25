# ファイル管理コントローラー
class Admins::StoredFilesController < Admins::ApplicationController
  before_action :authenticate_admin_user!
  before_action :set_stored_file, only: %i[ edit update destroy ]

  # 一覧画面
  #
  # ・管理画面のファイル一覧
  # ・ファイルモーダルからの一覧取得API
  def index
    list_service = AdminServices::StoredFileServices::ListService.new
    json_service = AdminServices::StoredFileServices::JsonService.new

    @images_only = params[:images_only]
    @keyword = params[:keyword]

    stored_files = list_service.get_list(@images_only == "1", @keyword)
    @pagy, @stored_files = pagy(:offset, stored_files, limit: request.format.symbol == :json ? 3 : 5)

    respond_to do |format|
      format.html { render }
      format.json {
        stored_files_json = json_service.to_list_json(view_context, @stored_files)

        # sleep 1 # JS動作確認用

        render json: {
          stored_files: stored_files_json,
          pagination_meta: DataServices::PaginationService.pagination_meta(@pagy)
        }
      }
    end
  end

  # 新規作成画面
  def new
    @stored_file = StoredFile.new
  end

  # 更新画面
  def edit
  end

  # 新規作成処理
  #
  # ・管理画面のファイル新規作成
  # ・ファイルモーダルからの新規作成API
  def create
    edit_service = AdminServices::StoredFileServices::EditService.new

    @stored_file = StoredFile.new(stored_file_params)

    edit_service.update_stored_file_attribute(@stored_file)

    if @stored_file.save
      respond_to do |format|
        format.html { redirect_to admin_stored_files_path, notice: t("app.messages.created") }
        format.json {
          # sleep 1 # JS動作確認用

          render json: { status: true }
        }
      end
    else
      respond_to do |format|
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: { errors: @stored_file.errors }, status: :unprocessable_entity }
      end
    end
  end

  # 更新処理
  def update
    @stored_file.assign_attributes(stored_file_params_update)

    if @stored_file.valid?
      # エラーがないとき

      @stored_file.save

      redirect_to edit_admin_stored_file_path(@stored_file), notice: t("app.messages.updated"), status: :see_other
    else
      # エラーがあるとき

      render :edit, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    @stored_file.destroy
    redirect_to admin_stored_files_path, notice: t("app.messages.destroyed"), status: :see_other
  end

  # カレントデータの取得
  private def set_stored_file
    @stored_file = StoredFile.find(params[:id])
  end

  # 変更可能な項目だけを絞り込む
  private def stored_file_params
    params.require(:stored_file).permit(:title, :description, :file)
  end
  private def stored_file_params_update
    params.require(:stored_file).permit(:title, :description)
  end
end
