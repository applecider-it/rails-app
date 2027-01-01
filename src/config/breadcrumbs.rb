# サイト側

# アカウント設定
crumb :account_home_index do
  link "アカウント設定", account_home_path
end

# ユーザー情報更新
crumb :edit_account_user do
  link "ユーザー情報更新", edit_account_user_path
  parent :account_home_index
end

# メールアドレス更新
crumb :new_account_email_address do
  link "メールアドレス更新", new_account_email_address_path
  parent :account_home_index
end

# ブログ一覧
crumb :posts do
  link "ブログ", posts_path
end

# ブログ詳細
crumb :post do |post|
  link post.title, post_path(post)
  parent :posts
end

#########################################################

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
crumb :admin_user_tweets do |user|
  link "ツイート一覧", admin_user_tweets_path(user)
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

# ブログ一覧
crumb :admin_posts do
  link "ブログ", admin_posts_path
end

# ブログ新規作成
crumb :new_admin_post do
  link "新規作成", new_admin_post_path
  parent :admin_posts
end

# ブログ編集
crumb :edit_admin_post do |post|
  link post.title, edit_admin_post_path(post)
  parent :admin_posts
end

# 管理者一覧
crumb :admin_admin_users do
  link "管理者", admin_admin_users_path
end

# 管理者新規作成
crumb :new_admin_admin_user do
  link "新規作成", new_admin_admin_user_path
  parent :admin_admin_users
end

# 管理者編集
crumb :edit_admin_admin_user do |admin_user|
  link admin_user.name, edit_admin_admin_user_path(admin_user)
  parent :admin_admin_users
end

# 管理者操作履歴一覧
crumb :admin_admin_user_operation_histories do |admin_user|
  link "操作履歴覧", admin_admin_user_operation_histories_path(admin_user)
  parent :edit_admin_admin_user, admin_user
end

# 問い合わせ一覧
crumb :admin_inquiries do
  link "問い合わせ", admin_inquiries_path
end

# 問い合わせ編集
crumb :edit_admin_inquiry do |inquiry|
  link inquiry.valid_name, edit_admin_inquiry_path(inquiry)
  parent :admin_inquiries
end
