Rails.application.config.middleware.use OmniAuth::Builder do
  provider :google_oauth2,
    ENV["GOOGLE_AUTH_CLIENT_ID"],
    ENV["GOOGLE_AUTH_CLIENT_SECRET"],
    scope: "email,profile",
    callback_path: "/account/google/callback"
end

# 1. ブラウザ → Googleの認証画面
# 2. キャンセルする
# 3. Google → ブラウザを戻す（リダイレクト）
#       /account/google/callback?error=access_denied&state=...
# 4. OmniAuthがerrorを見つけて、on_failureを呼ぶ
# 5. on_failureが302を返す
#       /account/google/failure?message=access_denied
# 6. failureアクションが実行される
#
# Googleは失敗時も同じcallbackのURLに戻す
# failureへの振り分けは、アプリ側のOmniAuthがしている
OmniAuth.config.on_failure = proc do |env|
  message = Rack::Utils.escape(env["omniauth.error.type"].to_s)
  [ 302, { "location" => "/account/google/failure?message=#{message}" }, [] ]
end
