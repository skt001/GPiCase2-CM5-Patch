# GPi Case 2 SafeShutdown — CM5 移植版

**[English version](README.md)**

RetroFlag GPi Case 2 のセーフシャットダウンスクリプトを Raspberry Pi CM4 から CM5 へ移植したものです。本版は現行の 64-bit Raspberry Pi OS 環境および CM5 ベースの GPi Case 2 向けに最適化されています。

## 変更内容（CM4 → CM5）

### retropie_safe_shutdown_gpi2.py

| 項目 | CM4（オリジナル） | CM5（本版） |
|------|-------------------|-------------|
| GPIO ライブラリ | `RPi.GPIO` | `gpiozero`（`Button`, `OutputDevice`） |
| アーキテクチャ | `multiprocessing` + 無限ループ | `signal.pause()` によるイベント駆動 |
| コマンド実行 | `os.system()` + `sudo` | `subprocess.run()`（sudo 不要） |
| 二重実行防止 | なし | `_shutting_down` フラグ |
| シグナル処理 | なし | SIGTERM / SIGINT で GPIO クリーンアップ |
| LCD 切替機能 | `lcdrun()` で常駐監視 | 削除 |
| Python バージョン | `python` (2/3) | `python3` 必須 |
| shebang | なし | `#!/usr/bin/env python3` |

### retropie_install_gpi2.sh

| 項目 | CM4（オリジナル） | CM5（本版） |
|------|-------------------|-------------|
| 依存パッケージ | なし | `python3-gpiozero` を apt で自動インストール |
| ファイル配置 | wget で GitHub からダウンロード | ローカルファイルを `cp` で配置 |
| LCD スクリプト DL | `lcdfirst.sh`, `lcdnext.sh` をダウンロード | 削除 |
| 自動起動方式 | `/etc/rc.local` に追記 | systemd サービス (`gpi-safeshutdown.service`) |
| alsa-base.conf | wget でダウンロード | 削除（不要） |
| エラーハンドリング | なし | `set -e` で失敗時即中断 |

### 削除ファイル

- `retropielcdfirst.sh` — LCD/HDMI 初回切替（不要）
- `retropielcdnext.sh` — LCD/HDMI 常駐監視（不要）

## GPIO ピンアサイン

| ピン | BCM | 方向 | 用途 |
|------|-----|------|------|
| GPIO 26 | 26 | IN (pull-up) | 電源ボタン検知 |
| GPIO 27 | 27 | OUT (HIGH) | 電源有効信号 |

## インストール方法

### 前提条件

- Raspberry Pi CM5 + GPi Case 2
- RetroPie がインストール済み
- インターネット接続（apt 用）

### 手順

```bash
# 1. このリポジトリのフォルダ一式を端末上に配置
cd GPiCase2-CM5-Patch/cm5_safe_shutdown

# 2. root で実行
sudo bash retropie_install_gpi2.sh
```

スクリプトが以下を自動実行する：

1. `python3-gpiozero` パッケージのインストール
2. `retropie_safe_shutdown_gpi2.py` → `/opt/RetroFlag/SafeShutdown.py` にコピー
3. `gpi-safeshutdown.service` → `/etc/systemd/system/` にコピー
4. systemd サービスの有効化
5. 再起動

### 手動インストール

```bash
sudo apt-get update
sudo apt-get install -y python3-gpiozero

sudo mkdir -p /opt/RetroFlag
sudo cp retropie_safe_shutdown_gpi2.py /opt/RetroFlag/SafeShutdown.py
sudo cp gpi-safeshutdown.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable gpi-safeshutdown.service
```

再起動して反映：

```bash
sudo reboot
```

## 動作確認

再起動後、GPi Case 2 の電源ボタンを押すと EmulationStation が終了し、安全にシャットダウンされる。

## トラブルシューティング

### サービス状態の確認

```bash
sudo systemctl status gpi-safeshutdown
```

### ログの確認

```bash
sudo journalctl -u gpi-safeshutdown -f
```

### GPIO ピンの確認

```bash
gpioinfo | grep -E "line (26|27)"
```
