# ARGV[i]で引数の経過年数を取得できます。
years = ARGV[0].to_i

cats = 0
kitten_0 = 1  # 0歳の子猫
kitten_1 = 0  # 1歳の子猫

years.times do
  # ① 1歳の子猫が猫になる
  new_cats = kitten_1
  cats += new_cats

  # ② 猫が子猫を産む（今年分）
  born_kittens = cats

  # ③ 年齢更新
  kitten_1 = kitten_0
  kitten_0 = born_kittens
end

total_kittens = kitten_0 + kitten_1

p({ cat: cats, kitten: total_kittens })