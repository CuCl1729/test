#> test:battle/action/skill_cast/build
# 選択中のタイプ・効果からstorage test: magic.playerを組み立て、消費MPを#skill_cost test.temporaryへ返す
#
# クラフト時と同じアセット関数(test:asset/magic/type|effect|status/<id>)をそのまま呼ぶことで、
# 戦闘中の消費MPや効果の内容がクラフトした魔法と必ず一致するようにしている。
# レジストリ駆動なのでタイプ・効果を増やしてもここは無改修
# @context 詠唱者(#oh_my_dat:pleaseは呼び出し元で実行済み)
# @within
#   function test:battle/action/skill_cast/aoe
#   function test:battle/action/skill_cast/projectile_resolve
#   function test:battle/action/skill_cast/self

function test:asset/magic/reset

data modify storage test: registry_work.combo.type_flags set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic.select.type

function test:magic/registry/queue_types
function test:battle/action/skill_cast/build_type_loop

function test:magic/registry/queue_effects
function test:battle/action/skill_cast/build_effect_loop

# 範囲拡大の合算はクラフト時と同じ仕上げ工程を使う
function test:magic/crafter/finalize

data remove storage test: magic.player
data modify storage test: magic.player set from storage test: magic.loot.status
scoreboard players operation #skill_cost test.temporary = #cost test.temporary
# 支払い(test:magic/pay)は magic.player.cost を読む(クラフトした魔法のアイテムと同じ形にする)
execute store result storage test: magic.player.cost int 1 run scoreboard players get #cost test.temporary

# 組み立て終わりに今の禁止設定(battle:0b)へ再検証する。MPの支払い・手番の消費より前に拒否する
execute store result score #cast_ok test.temporary run function test:magic/battle_allowed
execute unless score #cast_ok test.temporary matches 1 run data remove storage test: magic.player
return run scoreboard players get #cast_ok test.temporary
