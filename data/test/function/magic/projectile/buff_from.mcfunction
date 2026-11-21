#> test:magic/projectile/buff_from
# 弾が当てるバフの付与者を、撃った時点の参照値つきで status.data.buff_from に控える
# (当たる前に持ち主がログアウトしても、控えた値で計算できるようにするため)。
# 外側の付与者の場面(storage test: buff_from)は壊さずに戻す
# @context 詠唱者(弾の持ち主)
# @within function test:magic/projectile/cast
function test:buff/from/push
function test:buff/from/snap
data modify storage test: status.data.buff_from set from storage test: buff_from
function test:buff/from/end
