# exerceseのための架空のデータを生成するスクリプト
# このスクリプトは、Rの演習用に架空のデータを生成します。

###########################################################
#### r_exerecise_1.Rに使用するstudent_data.csvデータ  ####
# 乱数シードを設定（結果を再現可能にするため）
set.seed(123)

# 学生データを作成
n_students <- 100

student_data <- data.frame(
  student_id = 1:n_students,
  age = sample(18:25, n_students, replace = TRUE),
  gender = sample(c("男性", "女性"), n_students, replace = TRUE),
  major = sample(c("経済学部", "工学部", "文学部", "理学部"), n_students, replace = TRUE),
  math_score = round(rnorm(n_students, mean = 70, sd = 15), 1),
  english_score = round(rnorm(n_students, mean = 65, sd = 12), 1),
  study_hours = round(runif(n_students, min = 0, max = 8), 1)
)

# データの確認
head(student_data)
str(student_data)

# CSVファイルとして保存
write.csv(student_data, "data/student_data.csv", row.names = FALSE, fileEncoding = "UTF-8")

###########################################################
#### r_exercise_2.Rに使用するlifestyle_data.csvデータを作成####
# 変数間に現実的な関係を持たせて生成する
#   年収       ← 年齢・性別・学歴
#   既婚       ← 年齢・年収
#   精神的健康 ← 年収（弱い関係）
#   生活満足度 ← 年収・既婚・精神的健康
# ランダムシードを設定
set.seed(4)

# サンプルサイズ
n <- 100

# 基本属性
age <- sample(22:45, n, replace = TRUE)
gender <- sample(c("女性", "男性"), n, replace = TRUE)
education <- sample(c("大卒", "非大卒"), n, replace = TRUE, prob = c(0.6, 0.4))
male <- as.numeric(gender == "男性")
univ <- as.numeric(education == "大卒")

# 年収（万円）：年齢とともに上昇し、男性・大卒で高い
income <- round(250 + 10 * (age - 22) + 70 * male + 80 * univ + rnorm(n, 0, 100))
income <- pmax(income, 150) # 下限を150万円とする

# 既婚（0/1）：年齢・年収が高いほど既婚の確率が上がる
married <- rbinom(n, 1, plogis(-1.5 + 0.12 * (age - 22) + 0.004 * (income - 450)))

# 1〜5の整数に丸める関数
to_scale <- function(x) pmin(pmax(round(x), 1), 5)

# 精神的健康（1-5）：年収と弱く関係
mental_health <- to_scale(3 + 0.002 * (income - 450) + rnorm(n, 0, 0.9))

# 生活満足度（1-5）：年収・既婚・精神的健康が高いほど高い
life_satisfaction <- to_scale(
  3 + 0.003 * (income - 450) + 0.4 * married + 0.3 * (mental_health - 3) + rnorm(n, 0, 0.85)
)

# データフレームを作成
lifestyle_data <- data.frame(
  id = 1:n,
  age,
  gender,
  education,
  income,
  married,
  life_satisfaction,
  mental_health
)

write.csv(lifestyle_data, "data/lifestyle_data.csv", row.names = FALSE, fileEncoding = "UTF-8")
###########################################################
