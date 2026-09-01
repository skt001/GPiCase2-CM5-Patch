# config変更メモ — CM4 Bookworm 64bit 対応

## 背景

元のconfigは `[pi4]` セクションと `[cm5]` セクションで異なる設定を使っていた。  
Raspberry Pi OS Bookworm (64bit) ではグラフィックスタックがKMSに統一されており、  
CM4でも実質CM5と同じ設定が適切になるため、両セクションを揃えた。

---

## 変更点

### 共通 (lcd / hdmi 両ファイル)

#### `[pi4]` の `vc4-fkms-v3d` → `vc4-kms-v3d`

| 変更前 | 変更後 |
|---|---|
| `dtoverlay=vc4-fkms-v3d` | `dtoverlay=vc4-kms-v3d` |

**根拠:**  
`vc4-fkms-v3d` (fake KMS) はRaspberry Pi OS Bullseye世代までのドライバ。  
Bookworm (Debian 12ベース) では `vc4-kms-v3d` (full KMS) がデフォルトとなっており、  
fkmsオーバーレイはBookworm以降のカーネルでは動作保証外・非推奨。  
CM5が使う `vc4-kms-v3d-pi5` もfull KMSベースであり、  
CM4/CM5でKMSスタックを統一することで挙動の一貫性が得られる。

参考: Raspberry Pi公式ドキュメント "The KMS overlay"  
https://www.raspberrypi.com/documentation/computers/config_txt.html

---

### config_lcd.txt 固有

#### `[pi4]` セクションにDPI LCDオーバーレイを追加

変更前の `[pi4]` はKMSドライバのみでDPI設定がなく、CM4ではLCDに何も映らない状態だった。  
CM5と同じオーバーレイ・タイミングパラメータを `[pi4]` にも追加した。

```ini
# 追加した設定
dtoverlay=vc4-kms-dpi-generic
dtparam=hactive=640,hfp=41,hsync=40,hbp=41
dtparam=vactive=480,vfp=18,vsync=9,vbp=18
dtparam=clock-frequency=24000000
dtparam=rgb666-padhi
dtoverlay=audremap,pins_18_19
```

**根拠:**  
`vc4-kms-dpi-generic` オーバーレイはBCMビデオコアのDPIブロックをKMS経由で制御するもので、  
CM4 (BCM2711) / CM5 (BCM2712) ともにDPIブロックのハードウェア実装は共通。  
タイミング・フォーマット (640x480 rgb666-padhi) はパネル側の仕様であり、  
CMの世代に依存しない。

`audremap,pins_18_19` もPWMコントローラはCM4/CM5共通GPIOであり、そのまま適用できる。

---

### config_hdmi.txt 固有

#### レガシーオプションのコメント整理

`hdmi_group` / `hdmi_mode` / `hdmi_force_hotplug` / `hdmi_drive` に明示的な注記を追加。

**根拠:**  
これらのオプションはレガシーファームウェア (`start.elf`) 経由で機能していたもの。  
KMS環境 (CM4 Bookworm / CM5) ではファームウェアではなくカーネルDRMドライバが  
HDMI出力を制御するため、これらのパラメータは**完全に無視される**。  
CM4でもBookworm以降はKMSがデフォルトであり、fkmsに戻さない限り効果がない。  
誤解を防ぐためコメントで明記した（記述自体は互換のため残した）。

解像度固定が必要な場合の正しい方法:
```
# /boot/cmdline.txt に追記
video=HDMI-A-1:1920x1080@60
```

---

## 変更しなかった項目

| 項目 | 理由 |
|---|---|
| `[cm5]` セクション全体 | 元から正しい。変更なし。 |
| `overscan_scale=1` | KMSでは無効だが、既存コメントのまま残す。実害なし。 |
| `dtoverlay=dwc2,dr_mode=host` | CM4/CM5ともに同一設定で正しい。 |
| SafeShutdown (py/service/sh) | CM世代に依存しない実装のため変更不要。 |

---

## ファイル名について

元ファイル名 `config_cm5_*.txt` はCM5専用を示唆するが、  
今回の変更でCM4 Bookworm 64bitにも対応したため、  
`config_lcd.txt` / `config_hdmi.txt` への改名を推奨する。
