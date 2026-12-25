#> test:battle/action/flee/ring
# 向いている方と反対へ10・8ブロック先の柱を調べ、立てる所があればそこへ移す
# @context 逃げたプレイヤー(その場で、調べる向きと反対を向いた水平の向き)
# @within function test:battle/action/flee/dir

execute positioned ^ ^ ^-10 if function test:battle/action/flee/column run return 1
execute positioned ^ ^ ^-8 if function test:battle/action/flee/column run return 1
return fail
