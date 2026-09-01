# GPi Case 2 - CM5対応パッチファイル

**[English version](README.md)**

> **⚠️ WIP (Work In Progress): CM5対応は実験的です。動作保証はありません。**

## ファイル構成

| ファイル | 用途 |
|---|---|
| `ja/config_lcd.txt` | CM4 / CM5 内蔵LCD表示モード（DPI 640x480）— 日本語コメント |
| `ja/config_hdmi.txt` | CM4 / CM5 HDMI出力モード — 日本語コメント |
| `en/config_lcd.txt` | CM4 / CM5 built-in LCD mode — English comments |
| `en/config_hdmi.txt` | CM4 / CM5 HDMI output mode — English comments |

言語を選び、用途に応じてどちらかを `/boot/firmware/config.txt` にコピーして使用します。

> `ja/config_changes.md` には Bookworm 64bit / KMS への変更理由や差分メモがまとめられています。

## 初期セットアップ手順

### 前提条件

- Raspberry Pi OS (bookworm以降) がSDカードに書き込み済み
- CM5がGPi Case 2のキャリアボードに装着済み

### 手順1: SDカードの準備

PCでSDカードをマウントし、以下を設定します。

```bash
# config.txt を差し替え（LCDモードの場合）
cp ja/config_lcd.txt /boot/firmware/config.txt

# HDMIモードの場合はこちら
# cp ja/config_hdmi.txt /boot/firmware/config.txt

# SSH有効化（空ファイルを配置）
touch /boot/firmware/ssh
```

WiFiは Raspberry Pi Imager の設定画面、または `raspi-config` で事前設定してください。

### 手順2: 起動と接続確認

1. SDカードをCM5に挿入し、GPi Case 2の電源を入れる
2. LCDモード: 画面が表示されるか確認
3. HDMIモード: 外部モニタに映像が出るか確認
4. 映像が出ない場合はSSHで接続してトラブルシューティング:

```bash
# DPI/ディスプレイ関連のカーネルログ確認
dmesg | grep -E 'dpi|pinctrl|drm'

# GPIOの状態確認
cat /sys/kernel/debug/gpio

# ディスプレイ状態確認
modetest -M vc4
```

> 追記: HDMIモードはこのパッチセットで完全に動作検証されていません。HDMI出力は自己責任でご利用ください。

> HDMI音声を利用する場合は、Raspberry Pi OS上で PulseAudio を削除してください。
>
> ```bash
> sudo apt remove --purge pulseaudio
> sudo reboot
> ```
>
> Bookworm/KMS環境では PulseAudio が音声ルーティングの競合を引き起こす可能性があります。

### LCDモードのトラブルシューティング

映像が出ない場合、`config_lcd.txt` 内のコメントを参考に以下を順番に試してください:

1. `rgb666-padhi` → `rgb888` に変更
2. `hsync-invert` を有効化（コメント解除）
3. `vsync-invert` に切替
4. `pixclk-invert` を試す（ノイズがある場合）
5. `clock-frequency` を微調整（23500000～25000000）

## CM4との技術的な差異

| 項目 | CM4 | CM5 |
|---|---|---|
| SoC | BCM2711 | BCM2712 |
| GPIOコントローラ | SoC内蔵 | RP1チップ経由 |
| ディスプレイパイプライン | FKMS | KMS/DRM のみ |
| DPI LCD | `dpi24.dtbo` + レガシー設定 | `vc4-kms-dpi-generic` |
| DTオーバーレイ | `vc4-fkms-v3d` | `vc4-kms-v3d-pi5` |
| USB OTG | `dwc2` | `dwc2`（RP1 xHCIとは別系統） |

### LCDタイミングの変換

CM4のレガシー設定:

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

## 既知のリスク

**GPi Case 2のキャリアボードがCM5と物理的・電気的に互換性があるかが前提条件です。** CM5はCM4と同じ形状コネクタですが、一部ピンアサインが異なるため、キャリアボード側の回路によってはDPIの配線が繋がっていない可能性があります。
