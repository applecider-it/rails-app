# 固定ページ管理
# 
# ヘッドレスCMS
class PagesController < ApplicationController
  # 固定ページ詳細
  def show
    page_service = CmsServices::PageService.new
    
    @page = page_service.page(params[:id])
    raise ActionController::RoutingError, "Not Found" if @page.nil?
  end

  # 接続エラー時
  rescue_from Errno::ECONNREFUSED do |e|
    Rails.logger.error("#{e.class}: #{e.message}")
    render :error, status: :service_unavailable
  end
end
