# サイト側

# アカウント設定
crumb :users_home_index do
  link "アカウント設定", users_home_index_path
end

# ユーザー情報更新
crumb :edit_user_registration do
  link "ユーザー情報更新", edit_user_registration_path
  parent :users_home_index
end

# ファイル一覧
crumb :users_files do
  link "ファイル管理", users_files_path
  parent :users_home_index
end

# ファイル新規作成
crumb :new_users_file do
  link "新規作成", new_users_file_path
  parent :users_files
end

# ファイル編集
crumb :edit_users_file do |user_file|
  link user_file.title, edit_users_file_path(user_file)
  parent :users_files
end

# 管理画面

# 管理画面ホーム
crumb :admin do
  link "ダッシュボード", admin_path
end

# ユーザー一覧
crumb :admin_users do
  link "ユーザー", admin_users_path
  parent :admin
end

# ユーザー新規作成
crumb :new_admin_user do
  link "新規作成", new_admin_user_path
  parent :admin_users
end

# ユーザー編集
crumb :edit_admin_user do |user|
  link user.email, edit_admin_user_path(user)
  parent :admin_users
end

# ユーザーツイート一覧
crumb :admin_users_tweets do |user|
  link "ツイート一覧", admin_users_tweets_path(user)
  parent :edit_admin_user, user
end

# ユーザーファイル一覧
crumb :admin_users_files do |user|
  link "ファイル一覧", admin_users_files_path(user)
  parent :edit_admin_user, user
end
