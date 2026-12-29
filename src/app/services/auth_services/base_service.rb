# 認証管理
#
# 継承先で定義が必要な変数
#
# @fallback_path: リダイレクトパス
# @login_path: ログインパス
class AuthServices::BaseService
  attr_reader :login_path

  # セットアップ
  def setup(
    session:,
    request_path:,
    request_method:
  )
    # コントローラーセッション
    @controller_session = session

    # リクエスト情報
    @request_path = request_path
    @request_method = request_method

    @user = find_user_from_session

    # ユーザーが無効になった時に、ログイン状態の場合はログアウトする
    logout unless @user
  end

  # セッションキーの設定
  def set_session_key(session_key_prefix)
    @session_key_user_id = "#{session_key_prefix}_id"
    @session_key_after_login_path = "#{session_key_prefix}_after_login_path"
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

    find_valid_user(user_id)
  end

  # abstractメソッド
  # 有効なユーザーを返す。ない場合はnilを返す。
  def find_valid_user(user_id)
    raise NotImplementedError, "#{self.class}##{__method__} を実装してください"
  end
end
