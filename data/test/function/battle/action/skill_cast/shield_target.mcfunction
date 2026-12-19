#> test:battle/action/skill_cast/shield_target
# シールドを足して知らせる(量は呼び出し元が test:magic/effect/amounts で求めておく)
# @context 掛けられる人
# @within
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_self
execute if function test:magic/effect/shield run tellraw @a[distance=..64] ["",{selector:"@s"},{text:" にシールド！",color:gray}]
