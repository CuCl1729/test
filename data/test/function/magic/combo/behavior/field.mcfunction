#> test:magic/combo/behavior/field
# 実行位置 = 場を出す所。有限の時間だけ残り、一定間隔で円状に効果を出す。
# 場は「出した元」について動く(直接の詠唱ならプレイヤー、設置物なら設置物、飛んでいる弾なら弾)。
# 元が消えても場は終わらず、消えた位置に残って残りの時間ぶん効き続ける(test:magic/field/detach_check)
# @context 持ち主
# @within
#   function test:magic/combo/run_entry
#   function test:magic/periodic/fire_entry
function test:magic/field/spawn
