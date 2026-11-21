#> test:machine/check_core
# 核が無ければ1、あれば0を返す
# @context 機械のマーカー(実行位置は核)
# @input
#   macro {core}
#       核のブロック(ほかのキーも渡ってくるが使わない)
# @within function test:machine/tick_second

$execute unless block ~ ~ ~ $(core) run return 1
return 0
