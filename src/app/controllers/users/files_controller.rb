class Users::FilesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user_file, only: [:show, :destroy]

  def index
    list_service = UserServices::FileServices::ListService.new

    page = params[:page]

    @user_files = list_service.get_list(current_user, page)
  end

  def show
  end

  def new
    @user_file = current_user.user_files.build
  end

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

  def destroy
    @user_file.destroy
    redirect_to users_files_path, notice: "ファイルを削除しました。", status: :see_other
  end

  private def set_user_file
    @user_file = current_user.user_files.find(params[:id])
  end

  private def user_file_params
    params.require(:user_file).permit(:title, :description, :file)
  end
end