Rails.application.config.middleware.use OmniAuth::Builder do
  provider :google_oauth2,
    ENV["GOOGLE_AUTH_CLIENT_ID"],
    ENV["GOOGLE_AUTH_CLIENT_SECRET"],
    scope: "email,profile",
    callback_path: "/account/google/callback"
end

OmniAuth.config.on_failure = proc do |env|
  message = Rack::Utils.escape(env["omniauth.error.type"].to_s)
  [302, { "location" => "/account/google/failure?message=#{message}" }, []]
end