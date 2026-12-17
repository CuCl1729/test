#> test:battle/target/clear
# @sと同じ戦闘(test.battle.id)の battle_target だけを外す。他のアリーナで選択中の対象は残す
# @context その戦闘の参加者(行動している人、選ばれた敵、戦闘マーカーのどれでもよい)
# @within
#   function test:battle/**
#   function test:equip/**
#   function test:job/**

scoreboard players operation #target_battle test.battle.id = @s test.battle.id
execute as @e[tag=battle_target] if score @s test.battle.id = #target_battle test.battle.id run tag @s remove battle_target
