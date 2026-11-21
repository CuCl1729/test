#> test:battle/apply_weather
# @within function test:battle/setup
execute if score #battle_weather test.temporary matches 0 run weather clear
execute if score #battle_weather test.temporary matches 1 run weather rain
execute if score #battle_weather test.temporary matches 2 run weather thunder