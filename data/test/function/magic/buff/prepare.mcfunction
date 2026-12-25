#> test:magic/buff/prepare
# storage test: magic_buff.queue に入れたバフ一覧を、レジストリの kind を見て
#   magic_buff.debuff … 敵へ配るもの(kind:"debuff")
#   magic_buff.buff   … 味方へ配るもの(それ以外)
# へ振り分ける。queueが空でも必ず両方を空リストに作り直すので、
# 前に唱えた魔法のバフが残って誤爆することがない
# @within
#   function test:magic/buff/from_cast
#   function test:projectile/prepare_buff

data modify storage test: magic_buff.buff set value []
data modify storage test: magic_buff.debuff set value []

function test:magic/buff/split_loop
