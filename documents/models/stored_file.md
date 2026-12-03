# ユーザーファイルモデル

## DB

ActiveStorageと関連付けている

| 項目名 | 内容 | 型 | 詳細 |
|--------|--------|--------|--------|
| user_id | ユーザーID | references | [ユーザー](./user.md) |
| title | タイトル | string | 省略したときにはファイル名が入る |
| description | 詳細情報 | text |  |

