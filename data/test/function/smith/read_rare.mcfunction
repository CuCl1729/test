#> test:smith/read_rare
# レア度を持たない古い武器は、名前の色から読む(test:asset/weapon/sword/apply と同じ対応。色が無ければ0)
# @within function test:smith/read
data modify storage test: smith.cd.rare set value 0
execute if data storage test: smith.name{color:"dark_aqua"} run data modify storage test: smith.cd.rare set value 3
execute if data storage test: smith.name{color:"dark_purple"} run data modify storage test: smith.cd.rare set value 4
execute if data storage test: smith.name{color:"gold"} run data modify storage test: smith.cd.rare set value 5
