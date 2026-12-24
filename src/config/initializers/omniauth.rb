Rails.application.config.middleware.use OmniAuth::Builder do
  provider :google_oauth2,
    ENV["GOOGLE_AUTH_CLIENT_ID"],
    ENV["GOOGLE_AUTH_CLIENT_SECRET"],
    scope: "email,profile"
end
