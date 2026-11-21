#> test:magic/periodic/emitter_end
# 消える
# (乗っている持続物も test:tick の最後が passengers ごと道連れにする)
# @context 持ち主が使えない状態になった発生源
# @within
#   function test:magic/owner/rejoin
#   function test:magic/periodic/self_tick
#   function test:magic/timer/tick
tag @a remove magic_owner
tag @s add kill
