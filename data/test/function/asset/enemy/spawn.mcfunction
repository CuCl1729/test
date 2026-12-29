#> test:asset/enemy/spawn
# 実行位置に、asset.enemy.<id> の定義どおりの敵を、レベル level(1〜100 に収める)で召喚する。定義が無ければ何もしない
# @input
#   macro {id, level}
#       敵のid / レベル
# @within
#   function test:altar/call
#   function test:debug/spawn_enemy
#   function test:debug/spawn_enemy_id
#   function test:debug/spawn_goblin
#   function test:spawn/summon

$execute unless data storage test: asset.enemy.$(id) run return run function test:debug/log {msg:"敵「$(id)」の定義がありません"}

$data modify storage test: enemy_arg set value {id:"$(id)",level:$(level)}
$scoreboard players set #enemy_lv test.temporary $(level)
execute if score #enemy_lv test.temporary matches ..0 run data modify storage test: enemy_arg.level set value 1
execute if score #enemy_lv test.temporary matches 101.. run data modify storage test: enemy_arg.level set value 100
function test:asset/enemy/load with storage test: enemy_arg
function test:asset/enemy/summon with storage test: enemy
