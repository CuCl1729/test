#> test:status/scale/sum
# 内部。oh_my_dat の .test.job.scales から to に一致するルールを集め、#scale_acc test.big.hi / lo へ加算する。
# 成功したら 1、失敗したら 0 を返す(作業域 status_scale は終了時に消す)
# @context プレイヤー
# @input
#   macro {to}
#       加算先ステータス名
# @within
#   function test:consumable/heal
#   function test:status/scale/apply_big
#   function test:status/scale/apply_int
function #oh_my_dat:please
data modify storage test: status_scale.queue set value []
$data modify storage test: status_scale.queue append from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.scales[{to:"$(to)"}]
execute store result score #scale_ok test.buff.work run function test:status/scale/loop
data remove storage test: status_scale
return run scoreboard players get #scale_ok test.buff.work
