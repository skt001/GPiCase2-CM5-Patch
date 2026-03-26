# GPi Case 2 - CM5対応パッチファイル

> **⚠️ WIP (Work In Progress): CM5対応は実験的です。動作保証はありません。**

## ファイル構成

| ファイル | 用途 |
|---|---|
| `config.txt` | CM4用ベース設定（LCD表示モード） |
| `config_lcd.txt` | CM4用LCD専用設定 |
| `config_hdmi.txt` | CM4用HDMI出力設定 |
| `config_cm5_headless.txt` | **[WIP]** CM5ヘッドレス起動確認用（最小構成） |
| `config_cm5_lcd.txt` | **[WIP]** CM5 LCDモード挑戦版 |
| `overlays/dpi24.dtbo` | CM4用 DPI24 LCDオーバーレイ |
| `overlays/pwm-audio-pi-zero.dtbo` | Pi Zero用PWMオーディオオーバーレイ |

## CM5対応について

<!-- WIP: 以下は現時点での方針であり、実機での検証はまだ行われていません -->

### 背景

GPi Case 2は本来CM4向けに設計されています。CM5（BCM2712 / Pi 5世代）で動作させるには以下の差異に対処する必要があります。

| 項目 | CM4 (現状) | CM5 (対応必要) |
|---|---|---|
| SoC | BCM2711 | BCM2712 |
| GPIOコントローラ | SoC内蔵 | **RP1チップ経由** |
| ディスプレイパイプライン | dispmanx / FKMS | **KMS/DRM のみ** |
| DPIインターフェース | SoC直結 | **RP1経由のDPI** |
| DTオーバーレイ | `vc4-fkms-v3d` | `vc4-kms-v3d-pi5` |
| USB | dwc2 | **xhci (dwc3)** |

<!-- WIP: CM5のRP1経由DPIがGPi Case 2のキャリアボード配線と互換性があるかは未検証 -->

### 最大のリスク

**GPi Case 2のキャリアボードがCM5と物理的・電気的に互換性があるかが前提条件です。** CM5はCM4と同じ形状コネクタですが、一部ピンアサインが異なるため、キャリアボード側の回路によってはDPIの配線が繋がっていない可能性があります。

### 移植方針

<!-- WIP: 方針は暫定。実機テストの結果によって大幅に変わる可能性あり -->

- レガシーDPI設定 → KMSベースの `vc4-kms-dpi-generic` オーバーレイに置換
- 旧 `dpi24.dtbo` → 不使用（RP1のpinctrl非対応のため）
- `dwc2` → CM5ではxHCIが標準、省略
- PWMオーディオ → CM5未対応、一旦無効
- `[pi4]`セクションはそのまま残し、`[cm5]`セクションを追記（CM4互換性維持）

### LCDタイミングの変換

元の設定（CM4/レガシー）:

```ini
hdmi_timings=640 0 41 40 41 480 0 18 9 18 0 0 0 60 0 24000000 1
dpi_output_format=0x00016
```

CM5（KMS）での対応:

```ini
dtoverlay=vc4-kms-dpi-generic
dtparam=hactive=640,hfp=41,hsync=40,hbp=41
dtparam=vactive=480,vfp=18,vsync=9,vbp=18
dtparam=clock-frequency=24000000
dtparam=rgb666-padhi
```

## 確認手順

<!-- WIP: 以下の手順は未検証。実機で試しながら更新する -->

### ステップ1: ヘッドレス起動確認（SSH）

1. `config_cm5_headless.txt` を `/boot/config.txt` として配置
2. `/boot/ssh`（空ファイル）を配置してSSHを有効化
3. WiFi設定済みであることを確認
4. CM5をGPi Case 2に搭載して起動
5. SSH接続できるか確認

### ステップ2: SSHでの情報収集

```bash
# DPI関連のカーネルログ確認
dmesg | grep -i dpi

# デバイスツリーの確認
ls /proc/device-tree/

# GPIOの状態確認
cat /sys/kernel/debug/gpio

# ディスプレイ状態確認
modetest -M vc4
```

### ステップ3: LCDモード挑戦

1. `config_cm5_lcd.txt` を `/boot/config.txt` として配置
2. 再起動
3. LCDに映像が出るか目視確認
4. 映像が出ない場合はSSHでログを確認しパラメータ調整

### トラブルシューティング

<!-- WIP: 実機テスト後に追記予定 -->

映像が出ない場合の試行順序：

1. `rgb666-padhi` → `rgb888` に変更
2. `hsync-invert` / `vsync-invert` を有効化
3. `clock-frequency` を微調整（23500000～25000000）
4. SSHで `dmesg | grep -i dpi` を確認
5. `pixclk-invert` を有効化
