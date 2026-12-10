# マイページホームコントローラー
class Mypage::HomeController < ApplicationController
  before_action :authenticate_user!

  # マイページホーム
  def index
  end
end
