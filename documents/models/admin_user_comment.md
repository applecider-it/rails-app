# 管理者コメントモデル

## DB

論理削除付き

| 項目名 | 内容 | 型 | 詳細 |
|--------|--------|--------|--------|
| admin_user_id | 管理者ID | references | [管理者](./admin_user.md) |
| target_id | 対象を識別するためのID | string | ユーザーの場合は`user:<id>` |
| content | 内容 | text |  |
