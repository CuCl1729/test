#> test:machine/fluid/text_loop
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within
#   function test:machine/fluid/text
#   function test:machine/fluid/text_loop

execute unless data storage test: machine_work.fluid_queue[0] run return 0
data modify storage test: machine_work.fluid_queue[0].prev set value ""
data modify storage test: machine_work.fluid_queue[0].prev set from storage test: machine_work.fluid_text
function test:machine/fluid/text_one with storage test: machine_work.fluid_queue[0]
execute if score #tank test.temporary matches 1.. run function test:machine/fluid/text_add with storage test: machine_work.fluid_queue[0]
data remove storage test: machine_work.fluid_queue[0]
function test:machine/fluid/text_loop
