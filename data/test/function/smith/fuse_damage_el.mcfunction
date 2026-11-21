#> test:smith/fuse_damage_el
# 2本目にその属性があれば、1本目に無ければ写し、あれば項目ごとに高い方
# @input
#   macro {el}
#       属性
# @within function test:smith/fuse_damage
$execute unless data storage test: smith.bd.damage.$(el) run return 0
$execute unless data storage test: smith.cd.damage.$(el) run return run data modify storage test: smith.cd.damage.$(el) set from storage test: smith.bd.damage.$(el)
$function test:smith/fuse_damage_field {el:"$(el)",f:"atk"}
$function test:smith/fuse_damage_field {el:"$(el)",f:"hp_max"}
$function test:smith/fuse_damage_field {el:"$(el)",f:"def"}
$function test:smith/fuse_damage_field {el:"$(el)",f:"base"}
