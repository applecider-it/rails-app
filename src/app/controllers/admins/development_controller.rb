# 開発者向けページ
class Admins::DevelopmentController < Admins::ApplicationController
  before_action :authenticate_admin_user!

  def index
  end

  # リッチテキストエディター動作確認
  def richtext_editor_test
    form_service = DevelopmentServices::FormService.new
    initail_content = form_service.initail_content
    @content = params.fetch(:content, initail_content)
  end

  # Javascript動作確認
  def javascript_test
  end
end
