#> test:machine/process/check
# machine_work.recipes[0] を始められるなら #proc_ok = 1。材料は揃っていて液体のせいで始められないなら #machine_wait に理由を残す
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within function test:machine/process/pick_loop

scoreboard players set #proc_ok test.temporary 1
data modify storage test: machine_work.need set from storage test: machine_work.recipes[0].in
function test:machine/process/have_loop
execute if score #proc_ok test.temporary matches 0 run return 0
execute if data storage test: machine_work.recipes[0].fluid run function test:machine/fluid/enough with storage test: machine_work.recipes[0].fluid
execute if data storage test: machine_work.recipes[0].fluid_out run function test:machine/fluid/room with storage test: machine_work.recipes[0].fluid_out
