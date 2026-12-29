#> test:machine/run/start
# 搬入口の中から原石を探し(受け付けないものは test:machine/port/sort で出してある)、
# 見つかれば、蓄えた燃料から筐体の燃料の消費量(#machine_fuel_use)を引いて1個取り出し、処理を始める。
# 燃料が足りなければ「燃料切れ」。液体の要る前処理(def.fluid)は1回にセル1個分を使う。
# 原石が無ければ、「加工」タブの加工を始める(test:machine/process/start)。加工の材料も液体も無い機械では調べない
# @context 処理していない、形の揃った機械のマーカー
# @within function test:machine/run

scoreboard players set #machine_has_input test.temporary 0
data modify storage test: machine_work.port_queue set from storage test: machine_work.inputs
function test:machine/port/find_loop
execute if score #machine_has_input test.temporary matches 0 if score #machine_mat test.temporary matches 0 unless data storage test: machine_work.fluids run return 0
execute if score #machine_has_input test.temporary matches 0 run return run function test:machine/process/start
execute if data storage test: machine_work.def.fluid run function test:machine/fluid/enough with storage test: machine_work.def.fluid
execute if score #machine_wait test.temporary matches 2 run return 0

execute if score @s test.machine.fuel < #machine_fuel_use test.temporary run return run scoreboard players set #machine_no_fuel test.temporary 1
scoreboard players operation @s test.machine.fuel -= #machine_fuel_use test.temporary
execute if data storage test: machine_work.def.fluid run function test:machine/fluid/use with storage test: machine_work.def.fluid

function test:machine/port/take with storage test: machine_work.ore_port
scoreboard players set @s test.machine.progress 0
