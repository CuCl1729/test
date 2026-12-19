#> test:magic/combo/behavior/self_sustain
# 自分に掛かり続ける。
# バフ/デバフは継続時間・重ねがけ・掛け直しの仕組みをバフ側が既に持っているので、掛けるのは1回だけ
# (= 今までの自己魔法と同じ。毎パルス掛け直すと段数が毎秒増えてしまう)。
# 毎パルス効く回復とシールドだけを、続く時間ぶん繰り返す
# @context 持ち主
# @within
#   function test:magic/combo/run_entry
#   function test:magic/periodic/fire_entry
function test:magic/self/cast
execute if data storage test: magic.player.heal run return run function test:magic/cont/self_spawn
execute if data storage test: magic.player.shield run function test:magic/cont/self_spawn
