# 問い合わせ管理コントローラー
class Admins::InquiriesController < Admins::ApplicationController
  before_action :authenticate_admin_user!
  before_action :set_inquiry, only: %i[ edit update destroy restore ]

  # 一覧画面
  def index
    list_service = AdminServices::InquiryServices::ListService.new

    @keyword = params[:keyword]

    inquiries = list_service.get_list(@keyword)
    @pagy, @inquiries = pagy(:offset, inquiries, limit: 3)
  end

  # 更新画面
  def edit
  end

  # 更新処理
  def update
    @inquiry.assign_attributes(inquiry_params)

    if @inquiry.valid?
      # エラーがないとき

      @inquiry.save!

      redirect_to edit_admin_inquiry_path(@inquiry), notice: t("app.messages.updated"), status: :see_other
    else
      # エラーがあるとき

      render :edit, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    @inquiry.discard!

    redirect_to edit_admin_inquiry_path(@inquiry), notice: t("app.messages.destroyed"), status: :see_other
  end

  # 復元処理
  def restore
    @inquiry.undiscard!

    redirect_to edit_admin_inquiry_path(@inquiry), notice: t("app.messages.restored"), status: :see_other
  end

  # カレントデータの取得
  private def set_inquiry
    @inquiry = Inquiry.find(params.expect(:id))
  end

  # 変更可能な項目だけを絞り込む
  private def inquiry_params
    params.expect(inquiry: [ :status ])
  end
end
