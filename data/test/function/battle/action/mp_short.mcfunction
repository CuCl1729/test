#> test:battle/action/mp_short
# 選んだスキルのMPが足りなかったので、手番を使わずに行動の選び直しに戻す
# (「MPが足りません」は払う側が出してある。戻し方は test:battle/action/skill_cast/refused と同じ)
# @context 手番のプレイヤー
# @within
#   function test:battle/**
#   function test:job/**
function test:battle/ui/cleanup
execute if score @s test.settings.battle_ui matches 1 run function test:battle/ui/chat
execute if score @s test.settings.battle_ui matches 2 run function test:battle/ui/item
