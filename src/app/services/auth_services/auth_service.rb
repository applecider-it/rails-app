class AuthServices::AuthService
  def initialize(
    model,
    session,
    request_url, 
    fallback_url, 
    login_path,
    session_key_prefix
  )
    @model = model
    @controller_session = session
    @request_url = request_url
    @fallback_url = fallback_url
    @login_path = login_path
    @session_key_user_id = "#{session_key_prefix}_id"
    @session_key_after_login_url = "#{session_key_prefix}_after_login_url"

    @user = find_user
  end

  def current_user
    @user
  end

  def check_auth
    unless @user
      @controller_session[@session_key_after_login_url] = @request_url
      return @login_path
    end
    nil
  end

  def after_login_url
    @controller_session.delete(@session_key_after_login_url) || @fallback_url
  end

  def login(user)
    @controller_session[@session_key_user_id] = user.id
  end

  def logout
    @controller_session.delete(@session_key_user_id)
  end

  private def find_user
    @model.find_by(id: @controller_session[@session_key_user_id]) if @controller_session[@session_key_user_id]
  end
end
