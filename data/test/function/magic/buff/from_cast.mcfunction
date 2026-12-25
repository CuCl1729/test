#> test:magic/buff/from_cast
# 今の魔法(magic.player)のバフを、敵向け・味方向けに振り分ける
# @within
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_projectile
#   function test:magic/effect/load
#   function test:magic/field/member/members
data modify storage test: magic_buff.queue set value []
data modify storage test: magic_buff.queue set from storage test: magic.player.buff
function test:magic/buff/prepare
