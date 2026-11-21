#> test:buff/apply_queue_entry
# chance を書いた場合はその確率(%)でだけ付与する。書かなければ必ず付与する
# @context 付与対象
# @input
#   macro {id, stacks}
# @within function test:buff/apply_queue_loop

# chanceが書かれていなければ100%。既定値を潰さないよう、キーがある場合だけ読み込むこと
# (execute store resultは「コマンドが失敗したら0を書き込む」ため、
#  data getの失敗まかせにすると確率0%になって一切付与されなくなる)
scoreboard players set #chance test.buff.work 100
execute if data storage test: buff_work.queue_entry.chance store result score #chance test.buff.work run data get storage test: buff_work.queue_entry.chance

scoreboard players set #roll test.buff.work 0
execute store result score #roll test.buff.work run function test:rng/roll {key:"buff_chance",min:1,max:100}
execute if score #roll test.buff.work > #chance test.buff.work run return 0

# 付与者は storage test: buff_from(呼び出し元が置く。無ければ受け手自身)
$execute unless data storage test: asset.buff.types[{id:"$(id)"}] run return 0
$data modify storage test: buff_runtime.arg set value {op:"grant",id:"$(id)",count:$(stacks)}
function test:buff/from/take
function test:buff/op
