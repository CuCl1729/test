#> test:quest/hit/hit_p
# oh_my_dat を @s に向けてから、数を1増やす(@macro id/stage/need は test:quest/hit/hit と同じ)
# @context プレイヤー
# @input
#   macro {id, stage, need}
# @within function test:quest/hit/kill

function #oh_my_dat:please
$function test:quest/hit/hit {id:"$(id)",stage:$(stage),need:$(need),add:1}
