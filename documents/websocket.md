# WebSocket

## 基本方針

WebSocketサーバーは管理が大変なので、Pusherを利用し、必要最小限に留める。

利用は、最小限にするため、チャットでしか利用しない。

開発環境向けに、Pusher互換のSoketiでも動作可能にしている。

## Pusherのライブラリーの説明

チャンネル名に`presence-`があると、Pusherのライブラリー上ではprivate接続になる。

## アプリケーションで定義していること

チャンネル名と詳細情報の区切り文字は`---`

## Pusherブロードキャスト時

### チャット

チャンネルベースID: `presence-rails-chat-channel`

チャンネルIDの例: `presence-rails-chat-channel---default`

#### 入室退室ユーザー一覧取得時のユーザー情報

```
{
  id: string, <- Pusherの内部的な理由で文字列になっている
  {
    name: string,
  }
}
```

#### メッセージ送信

メッセージ名: `new-message`

```
{
  message: string,
  user: {
    id: integer,
    name: string,
  }
}
```
