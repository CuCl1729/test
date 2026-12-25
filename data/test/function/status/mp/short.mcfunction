#> test:status/mp/short
# 消費が払えなかったことを本人に出す(血の契約ならHP、それ以外はMP)
# @context 払えなかった人
# @within
#   function test:battle/action/skill_cast/pay
#   function test:consumable/heal
#   function test:status/mp/pay
execute if score @s test.job.blood_rate matches 1.. run return run tellraw @s [{text:"HPが足りません",color:gray}]
tellraw @s [{text:"MPが足りません",color:gray}]
