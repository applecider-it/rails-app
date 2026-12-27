# 認証管理
class AuthServices::AuthService
  attr_reader :login_path

  # コンストラクタ
  def initialize(
    model:,
    session:,
    request_url:,
    request_method:,
    fallback_url:,
    login_path:,
    session_key_prefix:,
    use_confirm: false
  )
    @model = model

    @controller_session = session
    @request_url = request_url
    @request_method = request_method

    @fallback_url = fallback_url
    @login_path = login_path

    @session_key_user_id = "#{session_key_prefix}_id"
    @session_key_after_login_url = "#{session_key_prefix}_after_login_url"

    @use_confirm = use_confirm

    @user = find_user

    # ユーザーが無効になった時に、ログイン状態の場合はログアウトする
    logout unless @user
  end

  # ログイン中のユーザー
  def current_user
    @user
  end

  # ログイン確認をして、非ログイン時には、ログインパスを返す
  def check_auth
    unless @user
      # 非ログイン時

      # GETメソッドの場合だけ、リダイレクトURLを保存
      if @request_method == "GET"
        @controller_session[@session_key_after_login_url] = @request_url
      end

      return @login_path
    end

    nil
  end

  # ログイン確認をして、ログイン時には、リダイレクトパスを返す
  def check_unauth
    if @user
      # ログイン時

      return @fallback_url
    end

    nil
  end

  # ログイン後のURLを返して、保存されている値を消す
  #
  # 値がない場合は、フォールバックURLを返す
  def after_login_url
    @controller_session.delete(@session_key_after_login_url) || @fallback_url
  end

  # ログイン
  def login(user)
    @controller_session[@session_key_user_id] = user.id
  end

  # ログアウト
  def logout
    @controller_session.delete(@session_key_user_id)
  end

  # セッションに保存されているIDからユーザー検索
  private def find_user
    user = @model.kept

    # 確認スコープが必要な時は付ける
    user = user.confirmed if @use_confirm

    if @controller_session[@session_key_user_id]
      return user.find_by(id: @controller_session[@session_key_user_id])
    end

    nil
  end
end
