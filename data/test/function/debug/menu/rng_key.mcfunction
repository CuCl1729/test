#> test:debug/menu/rng_key
# 抽選1つの Dialog を開く。今の状態と、ランダム / 最小 / 最大 / 値に固定 / シード / 再現のボタンを出す
# (fixable:0b の抽選は固定すると引き直しが終わらなくなるので、シードと再現だけ)
# @context メニューを開いたプレイヤー
# @input
#   macro {key}
#       抽選のキー
# @within function test:debug/menu/rng_line

data modify storage test: debug_work.rk set value {}
$data modify storage test: debug_work.rk merge from storage test: asset.debug.rng[{key:"$(key)"}]
$function test:debug/menu/rng_state {key:"$(key)"}
function test:debug/menu/rng_key_build with storage test: debug_work.rk
return run function test:debug/menu/show
