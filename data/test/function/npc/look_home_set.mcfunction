#> test:npc/look_home_set
# @context NPC の見た目
# @input
#   macro {yaw}
#       定義の向き
# @within function test:npc/look_home

$rotate @s $(yaw) 0
