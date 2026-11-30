# ユーザーホームコントローラー
class Users::HomeController < ApplicationController
  before_action :authenticate_user!

  # ユーザーホーム
  def index
  end
end