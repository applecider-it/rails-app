# 問い合わせモデル

ログインユーザーと、非ログインユーザーの場合がある。

## DB

論理削除付き

| 項目名 | 内容 | 型 | 詳細 |
|--------|--------|--------|--------|
| user_id | ユーザーID | references \| null | [ユーザー](./user.md) |
| name | お名前 | string \| null |  |
| email_address | メールアドレス | string \| null |  |
| content | お問い合わせ内容 | text |  |
| status | ステータス | integer |  |

