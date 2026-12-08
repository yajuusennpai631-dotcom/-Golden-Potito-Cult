# Golden Potito Farm

Roblox向けの本格農業シミュレーター。プレイヤーごとに小規模な農場を所有し、作物の栽培・収穫・販売と市場価格の変動を楽しむ。

## 開発方針

- 初期版は小規模農場から開始する。
- 最初のプレイ可能な目標は「畑を耕す → 作物を植える → 成長させる → 収穫する → 販売する → 保存する」。
- 農場・所持金・作物などの重要データはサーバー側で管理する。
- 機能を小さく分け、Studioで動作確認してから次へ進む。
- 将来の農地拡張や農機具追加を妨げない構成にする。

## 開発環境

- Roblox Studio
- Luau
- Rojo
- Git / GitHub

## ディレクトリ

- `src/ReplicatedStorage/Shared`: クライアントとサーバーで共有する設定・型
- `src/ServerScriptService`: サーバー側のゲームロジック
- `src/StarterPlayer`: プレイヤー側の処理
- `docs/`: 仕様書・開発資料

## セットアップ

1. Roblox Studioで空のBaseplateプロジェクトを作成する。
2. Rojoをインストールする。
3. このリポジトリをローカルにcloneする。
4. リポジトリのルートで `rojo serve` を実行する。
5. Roblox StudioのRojoプラグインから接続する。

Rojoの同期対象は `default.project.json` を参照。

## 開発資料

- [ゲーム仕様書](docs/GAME_SPEC.md)
- [初期アーキテクチャ](docs/ARCHITECTURE.md)
- [開発手順](docs/DEVELOPMENT.md)
- [AI共同開発ガイド（ChatGPT・Claude）](docs/AI_COLLABORATION.md)

## 開発状況

現在は開発基盤の初期化段階。ゲームプレイ機能はまだ実装していない。
