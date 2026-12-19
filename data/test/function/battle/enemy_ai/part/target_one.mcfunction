#> test:battle/enemy_ai/part/target_one
# @context 手番の敵
# @input
#   macro {fn}
#       test:battle/enemy_ai/part/<fn> を、同じ戦闘で生きているプレイヤーから乱数で選んだ1人として実行する
# @within
#   function test:battle/enemy_ai/gimmick/curse
#   function test:battle/enemy_ai/part/strike

function test:battle/target/random_player
$execute as @a[tag=rp_pick,limit=1] run function test:battle/enemy_ai/part/$(fn)
tag @a remove rp_pick
