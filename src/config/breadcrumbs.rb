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

# 管理画面

# ユーザー一覧
crumb :admin_users do
  link "ユーザー", admin_users_path
end

# ユーザー新規作成
crumb :new_admin_user do
  link "新規作成", new_admin_user_path
  parent :admin_users
end

# ユーザー編集
crumb :edit_admin_user do |user|
  link user.name, edit_admin_user_path(user)
  parent :admin_users
end

# ユーザーツイート一覧
crumb :admin_users_tweets do |user|
  link "ツイート一覧", admin_users_tweets_path(user)
  parent :edit_admin_user, user
end

# ファイル一覧
crumb :admin_stored_files do
  link "ファイル", admin_stored_files_path
end

# ファイル新規作成
crumb :new_admin_stored_file do
  link "新規作成", new_admin_stored_file_path
  parent :admin_stored_files
end

# ファイル編集
crumb :edit_admin_stored_file do |stored_file|
  link stored_file.title, edit_admin_stored_file_path(stored_file)
  parent :admin_stored_files
end
