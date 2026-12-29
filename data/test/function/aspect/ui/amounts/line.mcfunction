#> test:aspect/ui/amounts/line
# @input
#   macro {label, color, have}
#       相の表示名、色、量
# @within function test:aspect/ui/amounts/loop

$data modify storage test: aspect_work.amounts append value {text:"$(label)$(have)  ",color:"$(color)"}
