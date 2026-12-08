# =============================================================================
# R基礎演習 - 第2回: 回帰分析
# 内容: 単回帰分析、重回帰分析、ロジスティック回帰分析
# =============================================================================

# 作業環境のクリア
rm(list = ls())

# 図の日本語表示用（必要に応じてコメントを外す）
#par(family = "Meiryo") #Windows
#par(family= "HiraKakuProN-W3") #Mac

# ---- 1. データの読み込みと確認 ----

data <- read.csv("data/lifestyle_data.csv", fileEncoding = "UTF-8")

head(data) # 最初の6行
str(data) # データの構造
summary(data) # 基本統計量

# カテゴリカル変数をファクター型に変換
data$gender <- as.factor(data$gender)
data$education <- as.factor(data$education)

colSums(is.na(data)) # 欠損値の確認

# ---- 2. 変数間の関係の確認 ----
# 記述統計・相関は演習1で確認済み。回帰分析の前に散布図行列で全体を見ておく

correlation_vars <- c("age", "income", "life_satisfaction", "mental_health", "married")
pairs(data[correlation_vars], main = "散布図行列")

# ---- 3. 単回帰分析 ----
#  生活満足度（Y） =  年収（X） + 切片

model1 <- lm(life_satisfaction ~ income, data = data)
summary(model1)

plot(
     data$income,
     data$life_satisfaction,
     main = "年収と生活満足度の回帰分析",
     xlab = "年収（万円）",
     ylab = "生活満足度",
     pch = 16
)
abline(model1, col = "red", lwd = 2)

# ---- 4. 重回帰分析 ----
# 生活満足度を従属変数とし、年収を含む複数の独立変数を同時に投入する

model2 <- lm(
     life_satisfaction ~ age +
          gender +
          education +
          married +
          income +
          mental_health,
     data = data
)
summary(model2)

# 単回帰と重回帰の比較
summary(model1) # 単回帰
summary(model2) # 重回帰

# ---- 5. ロジスティック回帰分析 ----
# 既婚状況（0/1）を目的変数とする

# 年齢と既婚状況の関係（目的変数が0か1しかとらない）
plot(
     data$age,
     data$married,
     main = "年齢と既婚状況の関係",
     xlab = "年齢",
     ylab = "既婚状況（0=未婚・離死別, 1=既婚）",
     pch = 16
)

logit_model <- glm(
     married ~ age +
          gender +
          education +
          income +
          life_satisfaction +
          mental_health,
     data = data,
     family = binomial
)
summary(logit_model)

# オッズ比
round(exp(coef(logit_model)), 3)
