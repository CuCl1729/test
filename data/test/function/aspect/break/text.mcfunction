#> test:aspect/break/text
# @input
#   macro {label, color, n}
#       相と量
# @within function test:aspect/break/gain

$data modify storage test: aspect_work.text append value {text:"$(label)+$(n) ",color:"$(color)"}
