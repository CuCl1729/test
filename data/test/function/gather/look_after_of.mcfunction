#> test:gather/look_after_of
# 採った後の見た目にする
# @context 採取ポイント(interaction)
# @input
#   macro {type}
#       採取物(ほかのキーも渡ってくるが使わない)
# @within function test:gather/take

$function test:gather/look_after with storage test: asset.gather.$(type)
