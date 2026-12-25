#> test:magic/field/pulse/body
# ダメージ・回復・蘇生・爆風の1パルスぶん。
# magic.player はこの場のぶんに差し替えてある(呼び出し元の test:magic/field/tick が読んである)
#
# バフ/デバフはこの経路に任せない: 場は「中に入ったときに掛け、出たときに外す」ので、
# 毎パルス掛け直すと段数が毎秒増えてしまう。付け外しは test:magic/field/member/members が毎 tick 行う
# @context 場(at @s)
# @within function test:magic/field/pulse
function test:magic/beam/prepare

data modify storage test: magic_buff.buff set value []
data modify storage test: magic_buff.debuff set value []

scoreboard players operation #field_owner test.temporary = @s test.owner
execute as @a if score @s OhMyDatID = #field_owner test.temporary run tag @s add damage_attacker
# 攻撃の場面(エンチャントの命中時の効果。付与者は場の持ち主)
function test:buff/from/push
execute as @a[tag=damage_attacker,limit=1] run function test:buff/from/set
execute if data storage test: magic.player.data.ench run data modify storage test: buff_from.ench set from storage test: magic.player.data.ench
# 命中時のバフは、この場のぶんとして(段は増やさず、当たっている間は時間を保つ)
execute if data storage test: buff_from.ench run function test:enchant/src_key {p:"ef",obj:"test.magic.eid"}

execute store result score #aoe_radius test.temporary run data get storage test: magic.player.aoe.radius
scoreboard players set #beam_apply test.temporary 1
# 場の範囲は test:magic/field/draw が出し続けるので、パルスごとの爆発・点の演出は出さない
scoreboard players set #aoe_quiet test.temporary 1
function test:magic/aoe/scan
tag @e remove ench_src_hit
function test:magic/aoe/apply
tag @s add field_self
execute as @e[tag=ench_src_hit] run function test:magic/field/member/ench_member
tag @s remove field_self
tag @e remove ench_src_hit
scoreboard players set #aoe_quiet test.temporary 0
function test:buff/from/end

tag @a remove damage_attacker
