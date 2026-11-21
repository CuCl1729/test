#> test:debug/research_show_scan
# @context プレイヤー
# @input
#   macro {id}
#       観測のid
# @within function test:debug/research_show_scans

$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.research.scanned.$(id) run tellraw @s [{text:" $(id) ",color:"gold"},{storage:"test:",nbt:"asset.scan.$(id).name",color:"white"}]
