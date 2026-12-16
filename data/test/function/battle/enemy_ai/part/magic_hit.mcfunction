#> test:battle/enemy_ai/part/magic_hit
# #damage(test:battle/enemy_ai/gimmick/magic が作る)でダメージを与えて表示する
# @context 敵の魔法を受けるプレイヤー
# @within
#   function test:battle/enemy_ai/part/strike_buff_hit
#   function test:battle/enemy_ai/part/target_all
#   function test:battle/enemy_ai/part/target_one

function test:damage/

function test:damage/total

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" に",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:light_purple},{text:"ダメージ！",color:gray}]
