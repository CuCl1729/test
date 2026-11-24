#> test:asset/enemy/spawn
# 実行位置に、asset.enemy.<id> の定義どおりの敵を召喚する。定義が無ければ何もしない
# @input
#   macro {id}
#       敵のid
# @within
#   function test:debug/spawn_enemy
#   function test:debug/spawn_enemy_id
#   function test:debug/spawn_goblin
#   function test:spawn/summon

$execute unless data storage test: asset.enemy.$(id) run return run function test:debug/log {msg:"敵「$(id)」の定義がありません"}

$function test:asset/enemy/load {id:"$(id)"}
function test:asset/enemy/summon with storage test: enemy
