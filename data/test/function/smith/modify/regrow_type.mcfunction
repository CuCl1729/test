#> test:smith/modify/regrow_type
# そのサブステの種類を smith.rv.type に書く(無ければ書かない)
# @input
#   macro {i}
#       添字
# @within function test:smith/modify/regrow_values
$data modify storage test: smith.rv.type set from storage test: smith.cd.substatus[$(i)].type
