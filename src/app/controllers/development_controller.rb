# 開発者向けページ
class DevelopmentController < ApplicationController
  before_action :authenticate_user!, only: [ :ruby_test, :mail_test, :ac_test, :job_test ]

  def index
  end

  # Ruby動作確認
  def ruby_test
    ruby_service = DevelopmentServices::RubyService.new

    ruby_service.test current_user

    render :complate
  end

  # View動作確認
  def view_test
  end

  # Form動作確認
  def form_test
    setup_form_test
  end

  # Form動作確認（post処理）
  def form_test_post
    setup_form_test

    commit = params[:commit]
    confirm = params[:confirm]

    @form.assign_attributes(form_test_params)

    if @form.valid?
      # エラーがないとき

      if commit
        # 確定ボタンの時

        redirect_to development_form_test_path, notice: "フォーム送信しました。"
      else
        if confirm
          # 確認ボタンの時
          # 確認画面に遷移

          render :form_test_confirm
        else
          # 戻るボタンの時

          render :form_test
        end
      end
    else
      # エラーがあるとき
      # 全てのボタンで共通

      render :form_test, status: :unprocessable_entity
    end
  end

  private def form_test_params
    params.expect(form: [ :list_val, :radio_val, :datetime_val ])
  end

  # Javascript動作確認
  def javascript_test
    setup_form_test
    @name = "Test!!"
  end

  # Javascript送信動作確認
  def javascript_send_test
    render json: { status: true, form_data: params[:form_data] }
  end

  # テスト用フォームデータのセットアップ
  private def setup_form_test
    form_service = DevelopmentServices::FormService.new
    ret = form_service.form_data

    @form = ret[:form]
    @list_vals = ret[:list_vals]
    @radio_vals = ret[:radio_vals]
  end

  # respond_to動作確認
  def respond_to_test
    respond_to do |format|
      format.html { render plain: "Test" }
      format.json { render json: { status: true } }
    end
  end

  # メディア動作確認
  def media_test
  end

  # ルーターテスト動作確認
  def router_test
  end

  # スライドエディター動作確認
  def slide_editor_test
    render layout: "blank"
  end

  # スライドエディター動作確認 (Load)
  def slide_editor_test_load
    store_service = DevelopmentServices::SlideEditorService.new

    # sleep 1 # JS動作確認用

    render json: { content: store_service.load }
  end

  # スライドエディター動作確認 (Save)
  def slide_editor_test_save
    store_service = DevelopmentServices::SlideEditorService.new

    content = params[:content]

    store_service.save(content)

    # sleep 1 # JS動作確認用

    render json: { status: true }
  end

  # 地図動作確認
  def map_test
  end

  # アップロードテスト
  def upload_test
    uploaded_file = params[:attachment]

    form_service = DevelopmentServices::FormService.new
    form_service.upload_test(uploaded_file)

    respond_to do |format|
      format.html { redirect_to development_view_test_path, notice: "アップロードが完了しました！" }
      format.json {
        # sleep 1 # JS動作確認用

        render json: { status: true }
      }
    end
  end

  # メールテスト
  def mail_test
    SampleMailer.sample_mail(current_user).deliver_later
    render :complate
  end

  # ActionCableテスト
  def ac_test
    @room = "testroom"
  end

  # ActionCableテストの送信
  def ac_test_store
    actioncable_service = DevelopmentServices::ActioncableService.new

    actioncable_service.broadcast_message(params[:room], params[:message], current_user)
  end

  # ActionCableテストの存在確認の送信
  def ac_test_stay
    actioncable_service = DevelopmentServices::ActioncableService.new

    actioncable_service.broadcast_stay(params[:room], current_user)
  end

  # Job動作確認
  def job_test
  end

  # Job動作確認 開始
  def job_test_start
    job_service = DevelopmentServices::JobService.new
    render json: { status: job_service.start_job(current_user) }
  end

  # Job動作確認 状態確認
  def job_test_check
    job_service = DevelopmentServices::JobService.new
    render json: job_service.check_job(current_user)
  end

  # Job動作確認 削除
  def job_test_delete
    job_service = DevelopmentServices::JobService.new
    job_service.delete_job(current_user)
    render json: { status: true }
  end

  # アプリテスト
  def appli_test
  end

  # 開発者向け情報
  def dev_info
    @databases_info = DevelopmentServices::DatabaseInfoService.new.databases_info
  end

  # 管理者生成
  def create_admin
    DevelopmentServices::DatabaseService.new.create_admin
    render :complate
  end

  # すべてのユーザーを確認済みにする
  def confirm_all_users
    DevelopmentServices::DatabaseService.new.confirm_all_users
    render :complate
  end
end
