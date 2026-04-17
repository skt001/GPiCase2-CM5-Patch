# simple-dmg EmulationStation テーマ

このフォルダには、RetroPie / EmulationStation 用のテーマと、GPi Case 2 環境向けのインストーラが含まれています。

このテーマは `misaki_gothic.ttf` を優先的に使用します。小さな画面でも読みやすいクラシックなピクセルフォントで、Misaki フォントコミュニティに感謝します。

## 内容

- `theme.xml` — EmulationStation テーマ定義
- `install.sh` — テーマをコピーし、必要なフォントを取得するためのインストールヘルパー
- `assets/` — テーマのリソースとフォントサポート用ディレクトリ

## インストール

1. このリポジトリを RetroPie デバイスにコピーまたはクローンします。
2. ターミナルでこのフォルダに移動します。

```bash
cd ~/GPiCase2-CM5-Patch/simple-dmg
```

3. インストーラを実行します。

```bash
bash install.sh
```

スクリプトが成功メッセージを表示した場合、テーマは `~/.emulationstation/themes/simple-dmg` にインストールされています。

## フォント要件

このテーマは `misaki_gothic.ttf` を優先的に使用し、以下の方法でフォントを取得します。

1. 環境変数 `MISAKI_FONT_PATH` が設定されている場合は、そこからコピーします。
2. 設定された URL からダウンロードします。
3. 一般的なフォント格納場所から既存の `misaki_gothic*.ttf` を検索します。

すべての方法が失敗した場合は、`assets/fonts/misaki_gothic.ttf` を手動で配置して、再度インストーラを実行してください。

Misaki フォントが利用できない場合でも、通常のシステムフォントにフォールバックして表示できるため、テーマは引き続き使用可能です。

## 使い方

EmulationStation を起動し、テーマ設定から `simple-dmg` を選択します。

## 注意

- このテーマは EmulationStation フォーマットバージョン 6 を対象としています。
- `theme.xml` は `./assets/bg.png` とオプションのフォントファイルを参照します。
- このテーマはビジュアルスタイルのパッケージであり、RetroPie の実行時動作を変更するものではありません。
