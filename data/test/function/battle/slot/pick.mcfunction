#> test:battle/slot/pick
# 同じ戦闘の、同じ側(プレイヤーか敵か)の参加者が使っていない一番小さい番号を test.battle.slot に入れる
# @context 参加者
# @within function test:battle/open/enter_arena

scoreboard players reset @s test.battle.slot
scoreboard players operation #slot_battle test.battle.id = @s test.battle.id
scoreboard players set #slot_i test.temporary 0
function test:battle/slot/pick_loop
scoreboard players operation @s test.battle.slot = #slot_i test.temporary
