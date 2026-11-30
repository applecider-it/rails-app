# ActionCable

## ActionCableブロードキャスト時

### チャット

チャンネルベースID: `chat_channel`

チャンネルIDの例: `chat_channel.default`

#### ユーザー管理

ActionCableでは、Pusherみたいに、ユーザー管理の仕組みがないので、Redisで管理している。

Redisキーの構造: `presence:[チャンネルID]`

Redisキーの例: `presence:chat_channel.default`

#### 入室退室

```
{
  type: 'subscribed' | 'unsubscribed',
  {
    id: integer,
    email: string,
    name: string,
  }
}
```

#### ユーザー一覧

```
{
  type: 'users',
  [
    {
      id: integer,
      email: string,
      name: string,
    }
  ]
}
```

#### メッセージ送信

```
{
  type: 'message',
  {
    message: string,
    user: {
      id: integer,
      email: string,
      name: string,
    }
  }
}
```
