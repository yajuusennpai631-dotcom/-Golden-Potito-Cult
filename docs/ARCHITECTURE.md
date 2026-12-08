# 初期アーキテクチャ

## 原則

- ゲーム状態の正本はサーバーに置く。
- クライアントは入力と表示を担当する。
- 共有設定はReplicatedStorage/Sharedに置く。
- サーバー専用ロジックはServerScriptServiceに置く。
- クライアント専用処理はStarterPlayerScriptsに置く。

## 想定モジュール

| モジュール | 責務 |
|---|---|
| FarmService | 農場の割り当て・所有権 |
| FieldService | 畑区画と耕起状態 |
| CropService | 播種・成長・収穫 |
| InventoryService | 種子・収穫物の在庫 |
| MarketService | 市場価格・販売 |
| DataService | 保存・復元 |
| CropConfig | 作物の基本設定 |
| FarmConfig | 初期農場の設定 |
| MarketConfig | 基準価格・変動幅 |

この表は将来の分割案であり、必要になる前に全モジュールを作成しない。

## 通信・検証

クライアントからの要求はサーバーで検証する。プレイヤーの農場所有権、対象区画、所持品、数量、価格をサーバー側で確認してから状態を変更する。

RemoteEventは必要な操作が確定してから追加し、クライアントに経済データの決定権を与えない。
