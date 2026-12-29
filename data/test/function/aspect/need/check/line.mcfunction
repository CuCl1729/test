#> test:aspect/need/check/line
# @input
#   macro {label, have, n}
#       相の表示名、持っている量、要る量
# @within function test:aspect/need/check/one

$execute if score #asp_lack test.temporary matches 0 run return run data modify storage test: aspect_work.lines append value {text:"$(label) $(have)/$(n)",color:"green",italic:false}
$data modify storage test: aspect_work.lines append value {text:"$(label) $(have)/$(n)",color:"red",italic:false}
scoreboard players set #asp_ok test.temporary 0
$execute if data storage test: aspect_work{missing:""} run data modify storage test: aspect_work.missing set value "$(label) $(have)/$(n)"
