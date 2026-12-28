# 管理者操作履歴モデル

## DB

| 項目名 | 内容 | 型 | 詳細 |
|--------|--------|--------|--------|
| admin_user_id | 管理者ID | references | [管理者](./admin_user.md) |
| operation_type | 操作種別 | string |  |
| ip_address | IPアドレス | string |  |
| user_agent | ユーザーエージェント | text |  |
