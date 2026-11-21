#> test:gather/rank
# その採取物の道具の種類を見る
# @context プレイヤー
# @input
#   macro {type}
#       採取物(ほかのキーも渡ってくるが使わない)
# @within function test:gather/take

$function test:gather/rank_of with storage test: asset.gather.$(type)
