#> test:magic/periodic/fire_entry
# @context 一定間隔の発生源
# @input
#   macro {behavior}
#       組み合わせの表が選んだ発生のしかた(ほかのキーも渡ってくるが使わない)
# @within function test:magic/periodic/fire
$function test:magic/combo/behavior/$(behavior)
