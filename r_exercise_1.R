# =====================================
# R基礎演習 - 第1回: データの読み込みと記述統計
# 内容：データの読み込み、基本統計量、グラフ作成、相関
# Rの基本操作（実行方法、代入、型、関数など）は演習0（r_exercise_0.R）を参照
# =====================================

# 図の日本語表示用（必要に応じてコメントを外す）
#par(family = "Meiryo") #Windows
#par(family= "HiraKakuProN-W3") #Mac

# ---- 1. データの読み込み ----

data <- read.csv("./data/lifestyle_data.csv", fileEncoding = "UTF-8")

head(data) # 最初の6行
dim(data) # 行数と列数
names(data) # 変数名
summary(data) # 基本統計量

# 変数の説明
#   id                : 回答者ID
#   age               : 年齢
#   gender            : 性別（女性・男性）
#   education         : 学歴（大卒・非大卒）
#   income            : 年収（万円）
#   married           : 既婚状況（0=未婚・離死別, 1=既婚）
#   life_satisfaction : 生活満足度（1〜5、高いほど満足）
#   mental_health     : 精神的健康（1〜5、高いほど良好）

# ---- 2. 基本統計量（年収） ----

mean(data$income) # 平均
var(data$income) # 分散
sd(data$income) # 標準偏差
median(data$income) # 中央値

summary(data$income) #まとめて確認

# クロス集計
table(data$education, data$gender) # 学歴 × 性別
round(prop.table(table(data$education, data$gender), margin = 1) * 100, 1) # 行ごとの割合（%）

# ---- 3. グラフの作成 ----

# ヒストグラム
hist(
        data$income,
        main = "年収の分布",
        xlab = "年収（万円）",
        ylab = "頻度",
        col = "lightblue",
        breaks = 15
)

hist(data$age, main = "年齢の分布", xlab = "年齢")

# 箱ひげ図
boxplot(
        data$life_satisfaction,
        data$mental_health,
        names = c("生活満足度", "精神的健康"),
        main = "生活満足度と精神的健康の箱ひげ図",
        ylab = "得点（1〜5）"
)

boxplot(
        income ~ education,
        data = data,
        main = "学歴別年収の箱ひげ図",
        xlab = "学歴",
        ylab = "年収（万円）"
)

# 散布図（回帰直線つき）
plot(
        data$age,
        data$income,
        main = "年齢と年収の関係",
        xlab = "年齢",
        ylab = "年収（万円）",
        pch = 16
)
abline(lm(income ~ age, data = data), col = "red", lwd = 2)

# ---- 4. グループ別の平均と棒グラフ ----

education_mean <- aggregate(
        cbind(income, life_satisfaction) ~ education,
        data = data,
        FUN = mean
)
education_mean

barplot(
        education_mean$income,
        names.arg = education_mean$education,
        main = "学歴別平均年収",
        ylab = "平均年収（万円）"
)

# ---- 5. 相関係数 ----

cor(data$age, data$income) # 年齢と年収
cor(data$income, data$life_satisfaction) # 年収と生活満足度

# 相関行列
numeric_data <- data[, c("age", "income", "life_satisfaction", "mental_health")]
round(cor(numeric_data), 3)
