# 管理者コメントモデル

## DB

論理削除付き

| 項目名 | 内容 | 型 | 詳細 |
|--------|--------|--------|--------|
| admin_user_id | 管理者ID | references | [管理者](./admin_user.md) |
| target_id | 対象を識別するためのID | string | ユーザー: `user:<id>`<br />管理者: `admin_user:<id>`<br />ブログ投稿: `blog:<id>` |
| content | 内容 | text |  |
