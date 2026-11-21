#> test:smith/regrow_type
# @macro i: 添字。そのサブステの種類を smith.rv.type に書く(無ければ書かない)
$data modify storage test: smith.rv.type set from storage test: smith.cd.substatus[$(i)].type
