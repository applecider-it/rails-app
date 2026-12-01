# 開発者向けページ
class DevelopmentController < ApplicationController
  before_action :authenticate_user!, only: [:ruby_test, :mail_test, :ac_test]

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
      format.json { render json: {status: true} }
    end
  end

  # メディア動作確認
  def media_test
  end

  # ルーターテスト動作確認
  def router_test
  end

  # リッチテキストエディター動作確認
  def richtext_editor_test
    form_service = DevelopmentServices::FormService.new
    initail_content = form_service.initail_content
    @content = params.fetch(:content, initail_content)
  end

  # スライドエディター動作確認
  def slide_editor_test
    render layout: 'blank'
  end

  # スライドエディター動作確認 (Load)
  def slide_editor_test_load
    store_service = SlideEditorServices::StoreService.new

    #sleep 1 # JS動作確認用

    render json: {content: store_service.load}
  end

  # スライドエディター動作確認 (Save)
  def slide_editor_test_save
    store_service = SlideEditorServices::StoreService.new

    content = params[:content]

    store_service.save(content)

    #sleep 1 # JS動作確認用

    render json: {status: true}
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
      format.json { render json: {status: true} }
    end
  end

  # メールテスト
  def mail_test
    SampleMailer.sample_mail(current_user).deliver_later
    render :complate
  end

  # ActionCableテスト
  def ac_test
    room_service = ChatServices::RoomService.new

    room = params[:room]

    ret = room_service.get_room_info(room)
    
    @rooms = ret[:rooms]
    @room = ret[:room]
  end

  # ActionCableテストの送信
  def ac_test_store
    actioncable_service = ChatServices::ActioncableService.new
    form = ChatForm.new

    form.assign_attributes({
      message: params[:message],
    })

    if form.valid?
      actioncable_service.broadcast(params[:room], form.message, current_user)

      render json: { status: 'OK' }
    else
      render json: {errors: form.errors}, status: :unprocessable_entity
    end
  end
end
