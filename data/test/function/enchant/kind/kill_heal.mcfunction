#> test:enchant/kind/kill_heal
# 撃破時のHP回復(test:enchant/compute から)。
# #en_lv = レベル
# @input
#   macro {percent}
#       1レベルあたりに回復する最大HPの割合(%)
# @within function test:enchant/compute_kind
$scoreboard players set #en_v test.temporary $(percent)
scoreboard players operation #en_v test.temporary *= #en_lv test.temporary
scoreboard players operation #en_heal test.temporary += #en_v test.temporary
