# 🚀 Pepper Tablet WebView Launcher

このプロジェクトは、PepperロボットのタブレットにWebブラウザを表示させるためのPythonスクリプトをDocker上で動作させるものです。  
指定したURLを表示し、50秒おきにリフレッシュします。

---

## 🛠️ 必要環境

- Pepper（NAOqiバージョン2.5系）
- Pepperと同じネットワーク上のUbuntuマシン
- Docker（インストール済み）
- 表示したいURLにPepperからアクセスできること（例：`http://example.com`）

---

## 📁 環境変数 `.env` の設定

このプロジェクトでは、PepperのIPアドレスと表示させるURLを `.env` ファイルで外部管理しています。  
リポジトリに含める `.env` ファイルの内容は以下の通りです：

```env
PEPPER_IP=XXX.XXX.XXX.XXX
TARGET_URL=http://example.com
```

`.env` ファイルはこのプロジェクトのルートディレクトリに保存してください。  
このファイルはパブリックリポジトリに含めないよう `.gitignore` に登録することを推奨します。

---

## 📦 Dockerイメージのビルドと実行

以下のコマンドを順に実行してください：

```bash
# Dockerイメージのビルド
docker build -t pepper-browser .

# Dockerコンテナの実行（Pepperと同じネットワークに接続されていること）
docker run -it --rm --network host --env-file .env pepper-browser
```

---

## 📌 注意事項

- `.env` ファイルが存在しない場合、スクリプトは起動に失敗します。
- Pepper のタブレット機能（`ALTabletService`）が有効であることを確認してください。
- Pepper のタブレットがスリープ状態にある、あるいはネットワークが切断されている場合、Webページが表示されないことがあります。
- 表示中のWebページは 60 秒ごとに自動的に再読み込みされます。
- Docker コンテナは実行ごとに自動的に終了し、不要なリソースを残しません。

---

## 📂 `.gitignore` の設定例

このプロジェクトでは、機密情報を `.env` ファイルで管理しています。  
以下のように `.gitignore` ファイルを設定することを推奨します：

```gitignore
.env
```