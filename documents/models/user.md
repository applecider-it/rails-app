# ユーザーモデル

論理削除前に、関連テーブルも削除している。

## DB

論理削除付き

| 項目名 | 内容 | 型 | 詳細 |
|--------|--------|--------|--------|
| email | メールアドレス | string | devise標準 |
| encrypted_password | パスワード | string | devise標準 |
| reset_password_token | パスワードリセットトークン | string | devise標準 |
| reset_password_sent_at | パスワードリセットトークン送信日時 | datetime | devise標準 |
| remember_created_at | リメンバー送信日時 | datetime | devise標準 |
| sign_in_count | ログイン回数 | integer | devise標準 |
| current_sign_in_at | 今回のログイン日時 | datetime | devise標準 |
| last_sign_in_at | 前回のログイン日時 | datetime | devise標準 |
| current_sign_in_ip | 今回のIPアドレス | string | devise標準 |
| last_sign_in_ip | 前回のIPアドレス | string | devise標準 |
| confirmation_token | 確認トークン | string | devise標準 |
| confirmed_at | 確認日時 | datetime | devise標準 |
| confirmation_sent_at | 確認メール送信日時 | datetime | devise標準 |
| unconfirmed_email | 変更途中のメールアドレス | string | devise標準 |
| failed_attempts | 失敗回数 | integer | devise標準 |
| unlock_token | アンロックトークン | string | devise標準 |
| locked_at | ロック日時 | datetime | devise標準 |
| name | 名前 | string |  |
| provider | 認証プロバイダー | string | Omniauth用 |
| uid | 認証UID | string | Omniauth用 |
