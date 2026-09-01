# Stereo Downsample Fix (CM5 / GPi Case 2)

## 出典URL

- https://sinisterspatula.github.io/RetroflagGpiGuides/StereoDownsampleFix

## 目的

このフォルダは、`/etc/asound.conf` の上書きでステレオ→モノラル化を切り替えるための最小構成です。

現行 64bit の CM4/CM5 バージョン向けに、両機種で共通の ALSA プロファイルを使います。

- `normal.conf`: 通常プロファイル
- `mono.conf`: ダウンミックス用プロファイル
- `switch.sh`: プロファイル切替スクリプト（`on` / `off` / `status`）

## PulseAudio に関する注意（重要）

ALSA の `default` が PulseAudio 経由になっている場合、`/etc/asound.conf` を切り替えても `-D default` の再生に反映されないことがあります。

確認:

```bash
aplay -L | grep -A1 '^default$'
```

`default` が PulseAudio を指している場合は、次のどちらかを選んでください。

1. テストやアプリ側で ALSA デバイス/プロファイルを明示指定する。
2. `default` を ALSA 管理に戻したい場合は、PulseAudio 経路を無効化/削除する。

## 使い方

```bash
sudo ./switch.sh on
./switch.sh status
sudo ./switch.sh off
```

切替後は EmulationStation / エミュレータを再起動して、新しい音声経路を使わせてください。
