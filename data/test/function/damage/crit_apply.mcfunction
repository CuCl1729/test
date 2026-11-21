#> test:damage/crit_apply
# @input
#   macro {type}
#       fire | water | wood | metal | earth | physics
# @within function test:damage/crit

$scoreboard players operation #victim test.$(type)_damage *= #damage test.status.crit_damage
$scoreboard players operation #victim test.$(type)_damage /= #100 test.constant