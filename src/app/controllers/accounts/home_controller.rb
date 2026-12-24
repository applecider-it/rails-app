# マイページホームコントローラー
class Accounts::HomeController < ApplicationController
  before_action :authenticate_user!

  # マイページホーム
  def index
  end
end
