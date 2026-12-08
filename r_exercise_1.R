# =====================================
# R基礎演習 - 第1回: Rの基本と記述統計
# 内容：Rの基本操作、データの読み込み、基本統計量、グラフ作成、相関
# =====================================

# 図の日本語表示用（必要に応じてコメントを外す）
#par(family = "Meiryo") #Windows
#par(family= "HiraKakuProN-W3") #Mac

# ---- 1. 基本操作 ----

print("Hello World!")

# コメントアウト（#で始まる行は実行されません）

# 基本的な計算
10 + 5 # 足し算
10 - 5 # 引き算
10 * 5 # 掛け算
10 / 5 # 割り算
10^2 # べき乗
10 %% 3 # 余り

# 変数への代入
x <- 10
y <- 5
name <- "統計学"

x
name
x + y # 変数同士の計算

# ---- 2. データの読み込み ----

data <- read.csv("./data/student_data.csv", fileEncoding = "UTF-8")

head(data) # 最初の6行
dim(data) # 行数と列数
names(data) # 変数名
summary(data) # 基本統計量

# ---- 3. 基本統計量 ----

mean(data$math_score) # 平均
var(data$math_score) # 分散
sd(data$math_score) # 標準偏差
median(data$math_score) # 中央値

summary(data$math_score) #まとめて確認

# クロス集計
table(data$major, data$gender) # 専攻 × 性別
round(prop.table(table(data$major, data$gender), margin = 1) * 100, 1) # 行ごとの割合（%）

# ---- 4. グラフの作成 ----

# ヒストグラム
hist(
        data$math_score,
        main = "数学スコアの分布",
        xlab = "数学スコア",
        ylab = "頻度",
        col = "lightblue",
        breaks = 15
)

hist(data$english_score, main = "英語スコアの分布", xlab = "英語スコア")

# 箱ひげ図
boxplot(
        data$math_score,
        data$english_score,
        names = c("数学", "英語"),
        main = "数学と英語スコアの箱ひげ図",
        ylab = "スコア"
)

boxplot(
        math_score ~ major,
        data = data,
        main = "学部別数学スコアの箱ひげ図",
        xlab = "学部",
        ylab = "数学スコア"
)

# 散布図（回帰直線つき）
plot(
        data$math_score,
        data$english_score,
        main = "数学と英語のスコアの関係",
        xlab = "数学スコア",
        ylab = "英語スコア",
        pch = 16
)
abline(lm(english_score ~ math_score, data = data), col = "red", lwd = 2)

# ---- 5. グループ別の平均と棒グラフ ----

major_mean <- aggregate(
        cbind(math_score, english_score) ~ major,
        data = data,
        FUN = mean
)
major_mean

barplot(
        major_mean$math_score,
        names.arg = major_mean$major,
        main = "学部別数学平均スコア",
        ylab = "平均スコア"
)

# ---- 6. 相関係数 ----

cor(data$math_score, data$english_score) # 数学と英語
cor(data$study_hours, data$math_score) # 勉強時間と数学

# 相関行列
numeric_data <- data[, c("math_score", "english_score", "study_hours", "age")]
round(cor(numeric_data), 3)
