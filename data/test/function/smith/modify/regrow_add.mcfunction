#> test:smith/modify/regrow_add
# その grow を1増やす
# @input
#   macro {i}
#       選んだサブステの添字
# @within function test:smith/modify/regrow_loop
$execute store result score #sm_v test.temporary run data get storage test: smith.cd.substatus[$(i)].grow
scoreboard players add #sm_v test.temporary 1
$execute store result storage test: smith.cd.substatus[$(i)].grow int 1 run scoreboard players get #sm_v test.temporary
