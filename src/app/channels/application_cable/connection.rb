module ApplicationCable
  class Connection < ActionCable::Connection::Base
    # チャンネルから参照可能なオブジェクト
    identified_by :current_user

    # 接続時
    def connect
      self.current_user = find_verified_user
    end

    # ログイン中のユーザー取得
    private def find_verified_user
      session = cookies.encrypted[Rails.application.config.session_options[:key]]

      user_id = session["app_user_id"] if session

      user = User.kept.confirmed.find_by(id: user_id)

      return user if user

      reject_unauthorized_connection
    end
  end
end
