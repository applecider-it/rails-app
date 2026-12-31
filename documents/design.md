# 設計

## アプリケーション構成

- RailsのハイブリッドMPAでアプリケーションを管理。

- websocketはPusher。

  - 開発環境でsoketiを利用する場合は、`tools`のサーバーを起動する必要がある。

- アプリ化対応はPWA。

- 本番環境のファイル管理は、cloudinary。

- RenderなどのPaaSで動作する構成。

- Push通知は管理が大変なので利用しない。（必要な時は、メールなどで代用）

## Rails設計概要

- ビジネスロジックは、カテゴリーごとにフォルダを分けたサービスクラスにまとめている。

- Javascript,CSSのビルド管理は、Vite。

- CSS管理は、Tailwind。

  - @applyの利用は最小限にしている。

- Viteで管理する部分では、Javascriptを使わないでTypeScriptだけ利用している。

- インタラクティブな部分は、Vue（Composition API）をアイランドアーキテクチャで利用している。

## 通常のRails以外の構成

```
app/
  controllers/
    accounts/ <- アカウント管理
    admins/ <- 管理画面
      accounts/ <- 管理画面のアカウント管理
  javascript/
    entrypoints/ <- vite_railsのエントリーポイント
      フォルダを分けて管理ができなさそうなので、「___」を区切りに使っている。
    services/ <- ビジネスロジックなど
      (カテゴリーごとにディレクトリを分けて、そのなかにサービスクラスを配置している)
  services/ <- ビジネスロジックなど
    (カテゴリーごとにディレクトリを分けて、そのなかにサービスクラスを配置している)
    sample_services/ <- サービスクラス実装例
    .
    .
    .
  views/
    custom_generators/ <- カスタムジェネレーター（使い方はmemo.txt参照）
    .
    .
    .
  config/
    initializers/
      cors.rb
      mini_profiler.rb
      pusher.rb <- pusher用
      sanitize.rb <- サニタイズ設定
    vite.json <- vite_rails設定ファイル
    breadcrumbs.rb <- gretel用
    .
    .
    .
  data/ <- 静的データ
    .
    .
    .

(foreman用ファイル)
Procfile.dev
Procfile.prod

(npm関連の設定ファイル)
postcss.config.js
tailwind.config.js
tsconfig.json
vite.config.ts
```

## Rubyの名前空間の命名規則

モジュール名、クラス名の衝突を避けるため、accounts, adminsのように複数形にして、利用は最小限にしています。

## Rubyのサービスクラスの命名規則

モジュール名、クラス名の衝突を避けるため、カテゴリーごとのディレクトリには`_services`、サービスクラスには`_service`をポストフィックスにしている。

Railsのオートロードは、危なっかしいので、事故を減らすため、サービスクラスには、意図的にポストフィックスをつけています。

## Railswayじゃない部分

- モデルはDB構成に連動させるべきですが、コントローラーはドメインの区切りになるため、コントローラーとモデルが連携しすぎると、細かい変更が難しくなるため、連動を断っています

- コードの見通しをよくするため、ビジネスロジックは、コントローラーやモデルやconcernに書かないで、サービスクラスにまとめています。

- Viteを使うため、importmapは利用していない。

- turbo driveは、現在の通信環境では使わなくても何とかなるのに、副作用が多く、挙動が不自然になるため利用していない。

- stimulusは潰しがきかないので利用していない。

- credentialsは、暗号化されているとはいえ、環境変数がgitに混ざるのが気持ち悪いので利用していない。開発環境では、.envを使っている。

## その他の技術選択の理由

- activeadminは、ブラックボックスのため難しくなってくるので利用していない。

- deviseは、ブラックボックス化しやすいデザインパターンのため利用していない。代わりに、Rails標準の認証の仕組みを利用している。

- JSバリデーション、HTMLバリデーションは、サーバーのバリデーションを忘れることがあるため利用していない。

- turbo stream、HTMXなどの、お手軽インタラクティブツールは、実装できなくなる場合があるので利用していない。

- Reactは、メンテナンスコストが高くなるので利用していない。

- JSグローバルステート管理は、認知負荷が上がりメンテナンスコストが上がるため利用していない。

- アトミックデザインは、依存が階層的に広がり、変更のリスクが上がるため利用していない。

- DDD、クリーンアーキテクチャは、認知負荷が上がり、かえってメンテナンスコストが高くなるので利用していない。

- mixinは、衝突のリスクと、認知負荷が上がりメンテナンスコストが上がるため、アプリケーション側では利用していない。

## 独自CSSクラス

`app-`がプレフィックス

`app-admin-`が管理画面専用のプレフィックス

例：

```css
app-btn-primary
```

## 独自ヘルパー

`app_`がプレフィックス

例：

```ruby
app_field_error
```

## 独自のコントローラー共通メソッドやインスタンス変数

`app_`がプレフィックス

`app_admin_`が管理画面専用のプレフィックス

例：

```ruby
app_admin_require_superuser!

@app_admin_auth
```

### devise互換

認証関連はdevise互換のメソッドにしてあるので、プレフィックスはない。

例：

```ruby
authenticate_user!
```

## システムで利用するmetaタグ

`app-`がプレフィックス

app-user: ログイン中のユーザー情報

app-info: アプリケーション情報（管理画面でも利用する部分もある）

app-admin-user: ログイン中の管理者情報

## システムで利用するHTML ID

`app-`がプレフィックス

app-layout-header: アプリケーション用ヘッダー

app-container-common: 共通のコンテナ

## 独自言語情報

`app.`がプレフィックス

例：

```ruby
t("app.messages.updated")
```

## 独自コマンド

`myapp:`がプレフィックス

app:をプレフィックスにしたかったけど、rails側で利用している。

## ViewとViteの橋渡し

### ページごとのViteを読み込む

チャットページなど参照。

### アプリケーション用のJSオブジェクトを利用する

```javascript
window.App

window.App.funcs // <- Viewから直接利用したい関数を登録する
```

直接JSで、ViteとViewの橋渡しをする。

Appをパスカルケースにしている理由は、特別な変数だと明示的にするため。

## z-index

ページごとに自由に使える範囲: 0 ～ 29

ヘッダー: 30

モーダル: 60

ファイルモーダル: 80

トースト: 90

ローディング: 100

## その他

- `/config/locales/ja.yml`の、`errors.format`を`"%{message}"`にすることで、エラーメッセージを自由に組み立てられるようにしています。
