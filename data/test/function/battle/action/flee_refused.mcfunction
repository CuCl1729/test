#> test:battle/action/flee_refused
# ボスからは逃げられないので、何もせずに行動の選び直しに戻す(手番は終えない。test:battle/action/no_target と同じ)
# @context 逃げようとしたプレイヤー
# @within function test:battle/action/flee

tellraw @s [{text:"逃げられない",color:gray}]
function test:battle/ui/cleanup
execute if score @s test.settings.battle_ui matches 1 run function test:battle/ui/chat
execute if score @s test.settings.battle_ui matches 2 run function test:battle/ui/item
