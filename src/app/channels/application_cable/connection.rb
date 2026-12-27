module ApplicationCable
  class Connection < ActionCable::Connection::Base
    # チャンネルから参照可能なオブジェクト
    identified_by :current_user

    # 接続時
    def connect
      user = find_verified_user

      # ユーザーが取得できない場合は終了
      reject_unauthorized_connection unless user

      self.current_user = user
    end

    # ログイン中のユーザー取得
    private def find_verified_user
      session = cookies.encrypted[Rails.application.config.session_options[:key]]

      return nil unless session

      User.kept.confirmed.find_by(id: session["app_user_id"])
    end
  end
end
