#> test:debug/check_veins_differ
# [actionに合わせる] は turn を action の鉱脈に、[turnに合わせる] は action を turn の鉱脈に置き換える
# @input
#   macro {x, y, z, vein, other_vein}
#       同じ位置で鉱脈が違うアマスタの1行(vein は action、other_vein は turn)
# @within function test:debug/check_veins_pair

scoreboard players add #vein_issues test.temporary 1
$function test:debug/menu/link {key:"l0",label:"[actionに合わせる]",cmd:"function test:debug/vein_fix_place {dim:turn,x:$(x),y:$(y),z:$(z),id:$(vein)}"}
$function test:debug/menu/link {key:"l1",label:"[turnに合わせる]",cmd:"function test:debug/vein_fix_place {dim:action,x:$(x),y:$(y),z:$(z),id:$(other_vein)}"}
$tellraw @a[tag=debug_vein_viewer] [{text:" $(x) $(y) $(z) ",color:gray},{text:"action:",color:gray},{text:"$(vein)",color:gold},{text:" turn:",color:gray},{text:"$(other_vein)",color:gold},{text:" 違う ",color:red},{storage:"test:",nbt:"debug_work.link.l0",interpret:true},{text:" "},{storage:"test:",nbt:"debug_work.link.l1",interpret:true}]
