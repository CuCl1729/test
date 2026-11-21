#> test:machine/shape/casing_same
# 実行位置 = 筐体のブロック。
# 違う種類なら #machine_mixed を増やす
# @input
#   macro {block}
#       この機械の筐体のブロック(ほかのキーも渡ってくるが使わない)
# @within function test:machine/shape/casing

$execute unless block ~ ~ ~ $(block) run scoreboard players add #machine_mixed test.temporary 1
