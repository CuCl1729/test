#> test:smith/write/fx_put
# @input
#   macro {on, i}
# @within function test:smith/write/fx_one

$execute if data storage test: smith.h.fx[$(i)] run return run data modify storage test: smith.fx.$(on) append from storage test: smith.h.fx[$(i)]
$data modify storage test: smith.fx.$(on) append from storage test: smith.h.fx[-1]
