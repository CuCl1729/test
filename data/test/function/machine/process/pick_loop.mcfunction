#> test:machine/process/pick_loop
# machine_work.recipes の先頭から調べ、始められるものが先頭に来たら #proc_ok = 1 で止まる
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within
#   function test:machine/process/pick_loop
#   function test:machine/process/start

execute unless data storage test: machine_work.recipes[0] run return 0
function test:machine/process/check
execute if score #proc_ok test.temporary matches 1 run return 1
data remove storage test: machine_work.recipes[0]
function test:machine/process/pick_loop
