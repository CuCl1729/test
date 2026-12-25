#> test:smith/modify/regrow
# サブステの伸び方を振り直す。10レベルごとに伸びた回数(各サブステの grow)の合計はそのままに、どのサブステが伸びたかを
# 抽選し直し(rng substatus_regrow)、値を「表の値 ×(1 + grow)」で作り直す。サブステが1つ以下・まだ伸びていないときは断る
# @within function test:smith/modify/by
execute unless data storage test: smith.cd.substatus[1] run return run function test:smith/refuse {msg:"サブステが足りない"}
scoreboard players set #sm_total test.temporary 0
data modify storage test: smith.q set from storage test: smith.cd.substatus
function test:smith/modify/regrow_sum
execute if score #sm_total test.temporary matches 0 run return run function test:smith/refuse {msg:"まだ伸びていない"}

data modify storage test: smith.cd.substatus[].grow set value 0
execute store result score #sm_n test.temporary run data get storage test: smith.cd.substatus
scoreboard players remove #sm_n test.temporary 1
execute store result storage test: smith.rr.max int 1 run scoreboard players get #sm_n test.temporary
function test:smith/modify/regrow_loop

scoreboard players set #sm_i test.temporary 0
function test:smith/modify/regrow_values
scoreboard players set #sm_ok test.temporary 1
