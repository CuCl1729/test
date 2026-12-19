#> test:battle/action/flee_dir
# 敵と反対の向きから順に、左右45度ずつ回して全周の8方向を調べ、10・8ブロック先に立てる所があればそこへ移す
# (敵と反対が海のときは横や斜めへ逃がす。真後ろ=敵の向こう側は最後)
# @context 逃げたプレイヤー(その場で、敵の戻り先の方を向いた水平の向き)
# @within function test:battle/action/flee_move

execute if function test:battle/action/flee_ring run return 1
execute rotated ~45 0 if function test:battle/action/flee_ring run return 1
execute rotated ~-45 0 if function test:battle/action/flee_ring run return 1
execute rotated ~90 0 if function test:battle/action/flee_ring run return 1
execute rotated ~-90 0 if function test:battle/action/flee_ring run return 1
execute rotated ~135 0 if function test:battle/action/flee_ring run return 1
execute rotated ~-135 0 if function test:battle/action/flee_ring run return 1
execute rotated ~180 0 if function test:battle/action/flee_ring run return 1
return 0
