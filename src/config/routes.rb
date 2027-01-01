Rails.application.routes.draw do
  # Defines the root path route ("/")
  root "home#index"

  scope :account, module: :accounts, as: :account do
    # マイページTOP
    get "/" => "home#index", as: :home

    # 認証
    resource :session, only: [ :new, :create, :destroy ]

    # パスワード更新
    resources :passwords, only: [ :new, :create, :edit, :update ], param: :token

    # メールアドレス確認
    resources :confirmations, only: [ :new, :create, :edit, :update ], param: :token

    # メールアドレス更新
    resources :email_addresses, only: [ :new, :create, :edit, :update ], param: :token

    # ユーザー情報
    resource :user, only: [ :new, :create, :edit, :update, :destroy ]

    # Google認証（パスはOmniAuthの設定と合わせる）
    get "google/callback", to: "omniauth_sessions#from_omniauth"
    get "google/failure", to: "omniauth_sessions#failure"
  end

  # チャット
  get "/chat", to: "chat#top", as: :chat
  post "chat/store"

  # ツイート
  get "/tweet", to: "tweets#top", as: :tweet
  resources :tweets, only: [ :index, :create, :destroy, :update ]

  # ブログ
  resources :posts, only: [ :index, :show ]

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # お知らせページ
  get "info", to: "home#info"

  # Pusher認証
  post "pusher/auth", to: "home#pusher_auth"

  # アプリの開始画面
  get "appli_start", to: "home#appli_start", as: :appli_start

  # 各種ページ
  get "content/:slug", to: "home#content", as: :content

  # 問い合わせフォーム
  resource :inquiry, only: %i[new create]

  # 開発者向けページ
  #
  # productionでも確認したいので、条件分岐は付けていない。
  # 運用時には、消さないとまずい機能もあるので注意。
  get "development/index"
  get "development/ruby_test"
  get "development/view_test"
  get "development/form_test"
  post "development/form_test_post"
  get "development/javascript_test"
  post "development/javascript_send_test"
  post "development/respond_to_test"
  get "development/media_test"
  get "development/slide_editor_test"
  get "development/slide_editor_test_load"
  post "development/slide_editor_test_save"
  get "development/map_test"
  get "development/router_test"
  post "development/upload_test"
  get "development/mail_test"
  get "development/ac_test"
  post "development/ac_test_store"
  post "development/ac_test_stay"
  get "development/appli_test"
  get "development/job_test"
  post "development/job_test_start"
  post "development/job_test_check"
  post "development/job_test_delete"
  get "development/dev_info"
  post "development/create_admin"
  post "development/confirm_all_users"

  # 管理画面
  scope Rails.application.config.x.admin_path_prefix, as: "admin", module: "admins" do
    get "", to: "home#index"

    post "form/lock", to: "home#lock"
    post "form/unlock", to: "home#unlock"

    scope :account, module: :accounts, as: :account do
      # 認証
      resource :session, only: [ :new, :create, :destroy ]

      # パスワード更新
      resources :passwords, only: [ :edit, :update ], param: :token
    end

    # ユーザー管理
    resources :users, except: [ :show ] do
      member do
        patch :restore
      end

      scope module: :users do
        resources :tweets, only: [ :index ]
      end
    end

    # ファイル管理
    resources :stored_files, except: [ :show ]

    # ブログ管理
    resources :posts, except: [ :show ]

    # 管理者管理
    resources :admin_users, except: [ :show ] do
      member do
        patch :restore
        post :send_password_reset
        post :unlock_access
      end

      scope module: :admin_users do
        resources :operation_histories, only: [ :index ]
      end
    end

    # 管理者コメント
    resources :admin_user_comments, only: [ :index, :create, :destroy, :update ]

    # 問い合わせ管理
    resources :inquiries, except: [ :show, :new, :create ] do
      member do
        patch :restore
      end
    end

    # 開発者向けページ
    get "development/index"
    match "development/richtext_editor_test", via: [ :get, :post ]
    get "development/javascript_test"
  end

  # ジョブ管理
  mount MissionControl::Jobs::Engine, at: "/admin_secret_jobs"

  if Rails.env.development?
    # 開発環境用ジョブ管理
    mount Sidekiq::Web => "/sidekiq"
  end
end
