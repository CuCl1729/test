#> test:consumable/effect/heal_mp
# 両方を足した分だけ回復する(test:consumable/heal)
# @context 使う人
# @input
#   macro {percent, flat}
#       最大MPの何%回復するか / flat: 固定で回復する量(装備の説明文と同じ単位)
# @within function test:consumable/dispatch

$function test:consumable/heal {stat:"mp",percent:$(percent),flat:$(flat)}
