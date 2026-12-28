# 認証管理
class AuthServices::AuthService
  attr_reader :login_path

  # コンストラクタ
  def initialize(
    model:,
    session:,
    request_path:,
    request_method:,
    fallback_path:,
    login_path:,
    session_key_prefix:,
    use_confirm: false
  )
    # 利用するモデル User or AdminUser
    @model = model

    # コントローラーセッション
    @controller_session = session

    # リクエスト情報
    @request_path = request_path
    @request_method = request_method

    # URL情報
    @fallback_path = fallback_path
    @login_path = login_path

    # セッションキー生成
    @session_key_user_id = "#{session_key_prefix}_id"
    @session_key_after_login_path = "#{session_key_prefix}_after_login_path"

    @use_confirm = use_confirm

    @user = find_user_from_session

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
        @controller_session[@session_key_after_login_path] = @request_path
      end

      return @login_path
    end

    nil
  end

  # ログイン確認をして、ログイン時には、リダイレクトパスを返す
  def check_unauth
    if @user
      # ログイン時

      return @fallback_path
    end

    nil
  end

  # ログイン後のURLを返す
  def after_login_path
    path = @fallback_path

    if @controller_session[@session_key_after_login_path]
      path = @controller_session[@session_key_after_login_path]
      @controller_session.delete(@session_key_after_login_path)
    end

    path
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
  private def find_user_from_session
    return nil unless @controller_session[@session_key_user_id]

    user_id = @controller_session[@session_key_user_id]

    user = @model.kept
    # 確認スコープが必要な時は付ける
    user = user.confirmed if @use_confirm

    user.find_by(id: user_id)
  end
end
