#> test:magic/effect/load
# 今の魔法(magic.player)の効果のうち、範囲(test:magic/aoe/apply)が配るものを用意する:
#   #aoe_heal / #aoe_shield / #aoe_revive … するかどうか(量は test:magic/effect/amounts)
#   magic_revive … 蘇生の半径と%、magic_buff … 振り分けたバフ、magic_blast … 爆風の速さと半径
# 範囲に届く効果を足すときは、ここと test:magic/aoe/apply
# @within
#   function test:magic/aoe/cast_body
#   function test:magic/beam/prepare
execute store success score #aoe_heal test.temporary if data storage test: magic.player.heal
execute store success score #aoe_shield test.temporary if data storage test: magic.player.shield
execute store success score #aoe_revive test.temporary if data storage test: magic.player.revive
data modify storage test: magic_revive set value {radius:0,percent:0}
data modify storage test: magic_revive.radius set from storage test: magic.player.aoe.radius
data modify storage test: magic_revive.percent set from storage test: magic.player.revive.percent
function test:magic/buff/from_cast
data remove storage test: magic_blast
data modify storage test: magic_blast set from storage test: magic.player.blast
execute if data storage test: magic_blast run data modify storage test: magic_blast.radius set from storage test: magic.player.aoe.radius
