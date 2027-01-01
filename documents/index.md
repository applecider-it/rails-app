
# Railsアプリケーション

- [設計](./design.md)
- [WebSocket](./websocket.md)

## 実装内容

- [認証機能](./features/auth.md)
- [ツイート機能](./features/tweet.md)
- [チャット機能](./features/chat.md)
- [問い合わせ機能](./features/inquiry.md)
- [管理画面の排他制御](./features/lock.md)
- [管理者コメント](./features/admin_comment.md)

## モデル

`id`, `created_at`, `updated_at`, `discarded_at`の説明は省略しています。

- [ユーザー](./models/user.md)
  - [ユーザーツイート](./models/user_tweet.md)
- [ファイル](./models/stored_file.md)
- [管理者](./models/admin_user.md)
  - [管理者操作履歴](./models/admin_user_operation_history.md)
  - [管理者コメント](./models/admin_user_comment.md)
- [ブログ投稿](./models/post.md)
- [問い合わせ](./models/inquiry.md)

## 追加した要素

- vite
- tailwind
- vue
- discard

## その他

- ページ単位
  - 基本機能
    - お知らせ管理
    - ブログ機能
    - ファイルアップロード機能
    - ユーザー管理
    - 管理者管理
    - PWAのトップ画面
    - トップページ、静的ページの実装例
    - 問い合わせ管理
  - その他
    - メディア機能
    - 地図、GPS
    - スライドエディター（データはダミー）
    - 確認画面の実装例
    - ActionCableの実装例
    - スロージョブの経過観察実装例
    - ページ遷移しない独自ルーター
- 部品
  - JS（フォーム）
    - ドラッグアンドドロップによるファイル指定
    - 郵便番号検索
    - リッチテキストエディタ
    - 汎用モーダル
    - ファイル用モーダル
    - フォーム変更チェック
    - JSからのファイルアップロード
  - JS（その他）
    - クリップボード
    - PWA関連(JS)
    - トースト
    - ローディング演出
  - CSS
    - PWA関連(CSS)
    - Tailwindの特殊な利用例
- その他
  - カスタムジェネレーター実装例
