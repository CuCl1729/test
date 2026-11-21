#> test:debug/rng/set_value
# @input
#   macro {key, value}
#       抽選のキーと、毎回返させる値(範囲外の値もそのまま返すので、意図した範囲で指定すること)
# @within function test:debug/menu/rng_line

$data modify storage test: debug.rng.$(key).mode set value "value"
$data modify storage test: debug.rng.$(key).value set value $(value)

$function test:debug/menu/done {msg:"$(key) を値 $(value) に固定しました",page:"/page/rng {p:0}"}
