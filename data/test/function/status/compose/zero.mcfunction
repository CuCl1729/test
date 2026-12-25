#> test:status/compose/zero
# ユニークスキルの stat_zero のあいだ、実効値を0に固定する
# @context プレイヤー
# @input
#   macro {status}
#       ステータス名
# @within
#   function test:consumable/heal
#   function test:status/compose
#   function test:status/compose/big
$execute if data storage test: asset.big_stat.$(status) run scoreboard players set @s test.status.$(status).hi 0
$execute if data storage test: asset.big_stat.$(status) run scoreboard players set @s test.status.$(status).lo 0
$execute unless data storage test: asset.big_stat.$(status) run scoreboard players set @s test.status.$(status) 0
return 1
