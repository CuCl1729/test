#> test:battle/ui/target_hover_show
# 持ち手のアイテムに関係なく、対象選択トロッコを目線の位置に追従させる
# @context 対象選択中のプレイヤー
# @within function test:battle/ui/skill_hover_tick

execute anchored eyes positioned ^ ^-0.35 ^ run tp @e[tag=target_minecart,sort=nearest,limit=1] ~ ~ ~
