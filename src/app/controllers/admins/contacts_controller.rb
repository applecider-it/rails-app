# 問い合わせ管理コントローラー
class Admins::ContactsController < Admins::ApplicationController
  before_action :authenticate_admin_user!
  before_action :set_contact, only: %i[ edit update destroy restore ]

  # 一覧画面
  def index
    list_service = AdminServices::ContactServices::ListService.new

    @keyword = params[:keyword]

    contacts = list_service.get_list(@keyword)
    @pagy, @contacts = pagy(:offset, contacts, limit: 3)
  end

  # 更新画面
  def edit
  end

  # 更新処理
  def update
    @contact.assign_attributes(contact_params)

    if @contact.valid?
      # エラーがないとき

      @contact.save!

      redirect_to edit_admin_contact_path(@contact), notice: t("app.messages.updated"), status: :see_other
    else
      # エラーがあるとき

      render :edit, status: :unprocessable_entity
    end
  end

  # 削除処理
  def destroy
    @contact.discard!

    redirect_to edit_admin_contact_path(@contact), notice: t("app.messages.destroyed"), status: :see_other
  end

  # 復元処理
  def restore
    @contact.undiscard!

    redirect_to edit_admin_contact_path(@contact), notice: t("app.messages.restored"), status: :see_other
  end

  # カレントデータの取得
  private def set_contact
    @contact = Contact.find(params.expect(:id))
  end

  # 変更可能な項目だけを絞り込む
  private def contact_params
    params.expect(contact: [ :status ])
  end
end
