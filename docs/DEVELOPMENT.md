# 開発手順

## 必要なもの

- Roblox Studio
- Git
- Rojo
- Luau対応エディタ

## 初回セットアップ

1. このリポジトリをcloneする。
2. リポジトリのルートでRojoを起動する。
3. Roblox Studioで空のBaseplateを開く。
4. RojoプラグインからローカルのRojoサーバーへ接続する。
5. ExplorerにReplicatedStorage/Shared、ServerScriptService、StarterPlayer/StarterPlayerScriptsが表示されることを確認する。

## 固定農場のRojo同期

1. `default.project.json` でWorkspace/Farmsと4個の農場Modelを定義する。
2. リポジトリの変更をGitHub DesktopでPullする。
3. Rojoを起動し、Roblox Studioから接続する。
4. ExplorerのWorkspace/Farmsに `Farm01` ～ `Farm04` が表示されることを確認する。
5. 初期の割り当てテストでは空のModelでよい。地形・畑などは後続の作業で追加する。
6. サーバー起動時にFarmServiceがモデルを名前順に検索し、参加プレイヤーへ割り当てる。

## 開発ルール

- mainブランチは動作確認済みの状態に保つ。
- 大きな機能追加は作業ブランチで行う。
- 1つの変更で扱う機能を絞る。
- 変更後はStudioで動作確認する。
- 不具合は再現手順をIssueに記録する。
- 秘密情報や個人情報をリポジトリへ登録しない。
- DataStoreを使うテストは公開済み本番データと分離する。

## AIを使った開発

- GitHub上の最新コードを基準にする。
- AIへ依頼する際は対象ファイルと変更目的を明示する。
- 既存の命名・構成・設計に合わせる。
- 変更差分を確認してから取り込む。
- ChatGPTとClaudeが同じファイルを同時に編集しない。
- AIのコードはStudioで動作確認するまで完成扱いにしない。

## 最初の実装順

1. Rojo同期の確認
2. 畑区画のデータ構造
3. 畑の耕起状態
4. 小麦の播種と成長
5. 収穫と在庫
6. 販売と所持金
7. DataStore保存
8. 市場価格変動
