class Users::FilesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user_file, only: [:show, :destroy]

  def index
    @user_files = current_user.user_files.includes([:file_attachment]).order(created_at: :desc)
  end

  def show
  end

  def new
    @user_file = current_user.user_files.build
  end

  def create
    @user_file = current_user.user_files.build(user_file_params)

    # タイトル未入力時はアップロードされたファイル名を自動設定
    if @user_file.title.blank? && @user_file.file.attached?
      @user_file.title = @user_file.file.filename.to_s
    end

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