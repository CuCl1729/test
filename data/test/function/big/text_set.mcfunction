#> test:big/text_set
# 内部。big.fmt.<k> に「pre + n」の文字を入れる
# @input
#   macro {k, pre, n}
#       入れる先、前に付ける文字、数
# @within
#   function test:big/text_frac
#   function test:big/text_group
$data modify storage test: big.fmt.$(k) set value "$(pre)$(n)"
