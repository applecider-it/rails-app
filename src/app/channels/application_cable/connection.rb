module ApplicationCable
  class Connection < ActionCable::Connection::Base
    identified_by :current_user

    def connect
      self.current_user = find_verified_user
    end

    private

    def find_verified_user
      session = cookies.encrypted[Rails.application.config.session_options[:key]]

      user_id = session["app_user_id"] if session

      User.kept.confirmed.find_by(id: user_id) || reject_unauthorized_connection
    end
  end
end