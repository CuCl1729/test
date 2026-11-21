#> test:talk/skip_visit
# @input
#   macro {node}
# @within
#   function test:talk/skip
#   function test:talk/skip_go
$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk.visited append value {node:"$(node)"}
