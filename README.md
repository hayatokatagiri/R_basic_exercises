# Rによる統計学の基礎

## 概要

このリポジトリは、R統計解析の基礎を学習するための演習コードです。RStudio Cloudで実行することを前提としており、基本的なR操作から統計分析、データ可視化、回帰分析まで段階的に学習できます。
- 大学生向けの授業資料として作成
    - 使用実績　2025年、2026年　大阪公立大学、関西大学

もちろん、デスクトップ版のRStudioやPositronでも実行可能です。

## 演習構成

### 1: R基礎と記述統計 (`r_exercise_1.R`)
使用データ：`student_data.csv`（学生の成績データ）
- 基本操作（四則演算、変数への代入）
- CSVファイルの読み込みとデータの確認
- 記述統計（平均、分散、標準偏差、中央値）とクロス集計
- データ可視化（ヒストグラム、箱ひげ図、散布図、棒グラフ）
- グループ別の平均
- 相関分析（相関係数、相関行列）

### 2: 回帰分析 (`r_exercise_2.R`)
使用データ：`lifestyle_data.csv`（年収・生活満足度などのライフスタイルデータ）
- データの確認と前処理（ファクター型への変換、欠損値の確認）
- 記述統計と可視化（相関行列、散布図行列）
- 単回帰分析（年収 → 生活満足度）
- 重回帰分析（生活満足度を従属変数とし、年収・既婚・精神的健康などを投入）
- 回帰モデルの評価（決定係数、p値）と単回帰・重回帰の比較
- ロジスティック回帰分析（既婚状況を従属変数とする）とオッズ比

演習1を終えてから演習2に進むことを想定しています。

## 使用方法

### RStudio Cloudでの実行手順

#### 1. RStudio Cloudにアクセス
1. [RStudio Cloud](https://rstudio.cloud/)にアクセス
2. アカウントでログイン（未登録の場合は新規登録）

#### 2. プロジェクトの作成
1. 「New Project」をクリック
2. 「New Project from Git Repository」を選択
3. このリポジトリのURL `https://github.com/hayatokatagiri/R_basic_exercises.git` を入力
4. 「OK」をクリック

#### 3. 演習の実行
1. ファイルパネルから `r_exercise_1.R`（または `r_exercise_2.R`）を開く
2. コード全体を選択（Ctrl+A / Cmd+A）
3. 「Run」ボタンをクリック、または Ctrl+Enter / Cmd+Enter で実行
4. 結果をConsoleパネルとPlotsパネルで確認

### ローカルのRStudioでの実行（参考）

```bash
# リポジトリのクローン
git clone https://github.com/hayatokatagiri/R_basic_exercises.git

# ディレクトリに移動
cd [R_basic_exercises]

# RStudioでr_exercise_1.Rを開いて実行
```
もしくはこのページの「<>Code」の「Download ZIP」からダウンロード

### Positronでの実行
File > New Folder from Git...　でこのリポジトリのURL `https://github.com/hayatokatagiri/R_basic_exercises.git` を入力してOK

## ファイル構成

```
.
├── README.md
├── r_exercise_1.R
├── r_exercise_2.R
├── gen_data.R  # data/に演習用の架空データを作成するスクリプト（実行する必要なし）
└── data/
    ├── student_data.csv    # 学生データ（演習1で使用）
    └── lifestyle_data.csv  # ライフスタイルデータ（演習2で使用）
```

## 演習の進め方

### 初回実行時
1. ファイルが正しく読み込まれることを確認
2. コード全体を一度実行して全体の流れを把握
3. 各セクションのコメントを読んで理解を深める
4. 生成されたグラフやデータを確認

### 詳細学習時
1. セクションごとにコードを実行
2. 変数の値や関数の結果を個別に確認
3. パラメータを変更して結果の違いを観察


## トラブルシューティング

### エラーが発生した場合
1. **ファイル読み込みエラー**: `student_data.csv` / `lifestyle_data.csv` が `./data` ディレクトリにあり、作業ディレクトリがプロジェクトのフォルダになっていることを確認
2. **文字化け**: 日本語が正しく表示されない場合は、RStudio Cloudの言語設定を確認

### 実行が途中で止まった場合
1. Consoleで赤いストップボタンをクリック
2. `rm(list=ls())` でワークスペースをクリア
3. 最初から再実行

## 参考資料

### R言語の基礎
- [R公式サイト](https://www.r-project.org/)
- [RStudio公式ドキュメント](https://docs.rstudio.com/)

## ライセンス

このプロジェクトは教育目的で作成されています。自由に使用、修正、配布していただけます。

## 質問・サポート

演習に関する質問は授業中またはオフィスアワーにお願いします。

---

**更新日**: 2026年12月8日  
**作成者**: Hayato KATAGIRI