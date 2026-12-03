# 画像管理コントローラー
class Users::FilesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user_file, only: %i[ edit update destroy ]

  # 一覧画面
  def index
    list_service = UserServices::FileServices::ListService.new
    json_service = UserServices::FileServices::JsonService.new

    page = params[:page]
    images_only = params[:images_only]

    @user_files = list_service.get_list(current_user, page, images_only)

    respond_to do |format|
      format.html { render }
      format.json {
        files_json = json_service.to_list_json(view_context, @user_files)

        #sleep 1 # JS動作確認用

        render json: {
          user_files: files_json,
          pagination_meta: DataServices::PaginationService.pagination_meta(@user_files, view_context),
        }
      }
    end
  end

  # 新規作成画面
  def new
    @user_file = current_user.user_files.build
  end

  # 更新画面
  def edit
  end

  # 新規作成処理
  def create
    edit_service = UserServices::FileServices::EditService.new

    @user_file = current_user.user_files.build(user_file_params)

    edit_service.update_user_file_attribute(@user_file)

    if @user_file.save
      redirect_to users_files_path, notice: "ファイルをアップロードしました。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # 更新処理
  def update
    @user_file.assign_attributes(user_file_params_update)

    if @user_file.valid?
      # エラーがないとき

      @user_file.save

      redirect_to edit_users_file_path(@user_file), notice: "更新しました。", status: :see_other
    else
      # エラーがあるとき
      
      render :edit, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    @user_file.destroy
    redirect_to users_files_path, notice: "ファイルを削除しました。", status: :see_other
  end

  # カレントデータの取得
  private def set_user_file
    @user_file = current_user.user_files.find(params[:id])
  end

  # 変更可能な項目だけを絞り込む
  private def user_file_params
    params.require(:user_file).permit(:title, :description, :file)
  end
  private def user_file_params_update
    params.require(:user_file).permit(:title, :description)
  end
end