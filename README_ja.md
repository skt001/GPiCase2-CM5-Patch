# GPi Case 2 - CM5 パッチバンドル

**[English version](README.md)**

> **⚠️ WIP (Work In Progress): CM5対応は実験的です。動作保証はありません。**

このリポジトリは、RetroFlag GPi Case 2 向けの CM5対応コンポーネントを2つに分けて提供します。

1. CM5用の起動/表示設定ファイル
2. CM5用のSafeShutdownスクリプトとインストーラ

## リポジトリ構成

| フォルダ | 用途 |
|---|---|
| `cm5_boot_configs/` | CM5の起動/表示設定テンプレート（LCD/HDMI、英日コメント対応） |
| `cm5_safe_shutdown/` | SafeShutdown Pythonスクリプト、systemdサービス、インストールスクリプト |
| `simple-dmg/` | EmulationStationテーマとインストールヘルパー、フォント準備サポート |
| `stereo_downsample_fix/` | ステレオダウンサンプルからモノへの修正用 ALSA プロファイル切り替え |

## クイックスタート

### 1) 表示モード設定（LCD または HDMI）

`cm5_boot_configs` のREADMEを参照してください。

- [Boot Config Guide (EN)](cm5_boot_configs/README.md)
- [Boot Config Guide (JA)](cm5_boot_configs/README_ja.md)

### 2) SafeShutdown導入

`cm5_safe_shutdown` のREADMEを参照してください。

- [SafeShutdown Guide (EN)](cm5_safe_shutdown/README.md)
- [SafeShutdown Guide (JA)](cm5_safe_shutdown/README_ja.md)

### 3) テーマを導入する（任意）

`simple-dmg` の README を参照してください。

- [Theme Setup](simple-dmg/README.md)

### 4) オーディオ修正を適用する（任意）

`stereo_downsample_fix` の README を参照してください。

- [Audio Fix Guide](stereo_downsample_fix/README.md)

## 推奨セットアップ手順

1. SDカードを準備し、`cm5_boot_configs/` から用途に合う設定を適用
2. CM5を起動し、LCDまたはHDMI出力を確認
3. `cm5_safe_shutdown/` でSafeShutdownを導入
4. 再起動後、物理電源ボタンで安全にシャットダウンできるか確認

## 注意事項

- キャリアボードがCM5と物理的・電気的に互換であることが前提です。
- コメント内にCM4互換の記述を残していますが、対象はCM5です。
- 詳細なトラブルシューティングは各フォルダREADMEを参照してください。
