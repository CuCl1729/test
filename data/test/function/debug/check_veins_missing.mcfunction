#> test:debug/check_veins_missing
# [置く] はもう片方に置き、[消す] はこちらから消す
# @input
#   macro {dim, other, x, y, z, vein}
#       片方(dim)にしか無いアマスタの1行
# @within function test:debug/check_veins_pair

scoreboard players add #vein_issues test.temporary 1
$function test:debug/menu/link {key:"l0",label:"[置く]",cmd:"function test:debug/vein_fix_place {dim:$(other),x:$(x),y:$(y),z:$(z),id:$(vein)}"}
$function test:debug/menu/link {key:"l1",label:"[消す]",cmd:"function test:debug/vein_fix_remove {dim:$(dim),x:$(x),y:$(y),z:$(z)}"}
$tellraw @a[tag=debug_vein_viewer] [{text:" $(x) $(y) $(z) ",color:gray},{text:"$(vein)",color:gold},{text:" $(other)に無い ",color:red},{storage:"test:",nbt:"debug_work.link.l0",interpret:true},{text:" "},{storage:"test:",nbt:"debug_work.link.l1",interpret:true}]
return 1
