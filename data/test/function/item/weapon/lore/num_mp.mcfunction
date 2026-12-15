#> test:item/weapon/lore/num_mp
# storage test: lore_work.n のMP(内部は100倍の整数)を、MPの表示(test:big/text)と同じ見せ方の水色の数字にして行(lore_work.line)に足す
# @within
#   function test:item/magic/lore_mp
#   function test:item/weapon/lore/proc_magic
#   function test:item/weapon/lore/special_actions_loop
#   function test:item/weapon/lore/special_aoe

execute store result score #big_x test.temporary run data get storage test: lore_work.n
function test:big/from_int
function test:big/text
data modify entity @n[tag=text] text set value {color:"aqua",type:"nbt",storage:"test:",nbt:"big.text",interpret:true}
data modify storage test: lore_work.line append from entity @n[tag=text] text
