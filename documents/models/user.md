# ユーザーモデル

論理削除前に、関連テーブルも削除している。

## DB

論理削除付き

| 項目名 | 内容 | 型 | 詳細 |
|--------|--------|--------|--------|
| email_address | メールアドレス | string |  |
| password_digest | パスワード | string |  |
| name | 名前 | string |  |
| provider | 認証プロバイダー | string | Omniauth用 |
| uid | 認証UID | string | Omniauth用 |
| unconfirmed_email_address | 新しいメールアドレス | string | 未確定状態のメールアドレス<br />確定後はnull |
