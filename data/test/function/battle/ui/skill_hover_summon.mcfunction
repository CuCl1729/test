#> test:battle/ui/skill_hover_summon
# 目線の位置にトロッコを新規召喚し、
# スキルの一覧(test:battle/action/skill_list/build。「魔法…」・武器の技・職業スキル)を出す。
# 「魔法…」だけなら、種類の選択(レジストリ駆動)をそのまま出す
# 「スキル」の選択自体はメインハンドに持っているだけで検知するため、右クリックとの競合はない
# @context メインハンドに「スキル」アイテムを持っているプレイヤー
# @within function test:battle/ui/skill_hover_show
execute anchored eyes positioned ^ ^-0.35 ^ run summon chest_minecart ~ ~ ~ {Tags:[skill_minecart],NoGravity:1b,Invulnerable:1b}
function #oh_my_dat:please
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic.select
function test:battle/action/skill_list/build
execute if score #skill_list_n test.temporary matches 1 if data entity @n[tag=battle_marker,distance=..64] data.turn.active_skill_slot[{kind:"magic"}] run return run function test:battle/ui/skill_type_minecart_populate
function test:battle/ui/active_skill_minecart_populate {page:0}
