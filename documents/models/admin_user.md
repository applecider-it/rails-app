# 管理者モデル

## DB

| 項目名 | 内容 | 型 | 詳細 |
|--------|--------|--------|--------|
| email | メールアドレス | string | devise標準 |
| encrypted_password | パスワード | string | devise標準 |
| sign_in_count | ログイン回数 | integer | devise標準 |
| current_sign_in_at | 今回のログイン日時 | datetime | devise標準 |
| last_sign_in_at | 前回のログイン日時 | datetime | devise標準 |
| current_sign_in_ip | 今回のIPアドレス | string | devise標準 |
| last_sign_in_ip | 前回のIPアドレス | string | devise標準 |
| failed_attempts | 失敗回数 | integer | devise標準 |
| unlock_token | アンロックトークン | string | devise標準 |
| locked_at | ロック日時 | datetime | devise標準 |

