#> test:debug/check_veins_mine
# その鉱山の範囲の中のアマスタを、両方のマップから見て比べる
# @input
#   macro {id}
#       鉱山のid
# @within function test:debug/check_veins_loop

$function test:debug/mine_area {id:"$(id)"}
execute store result score #vein_ok test.temporary run function test:debug/check_veins_loaded with storage test: debug_work.mine_area
execute if score #vein_ok test.temporary matches 0 run function test:debug/menu/link {key:"l0",label:"[鉱山を読み込む]",cmd:"function test:debug/mine_load {mode:add}"}
$execute if score #vein_ok test.temporary matches 0 run return run tellraw @a[tag=debug_vein_viewer] [{text:"$(id): ",color:gold},{text:"読み込まれていない ",color:red},{storage:"test:",nbt:"debug_work.link.l0",interpret:true}]

$tellraw @a[tag=debug_vein_viewer] {text:"$(id):",color:gold}
scoreboard players set #vein_issues test.temporary 0
function test:debug/check_veins_area with storage test: debug_work.mine_area
execute if score #vein_issues test.temporary matches 0 run tellraw @a[tag=debug_vein_viewer] {text:" ずれなし",color:gray}
