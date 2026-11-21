#> test:smith/button_fuse
# 樽(at)のスロット26に、合成の費用(定数 fuse_xp_levels)を説明文に書いたボタンを置き直す。
# @input
#   macro {asset, config}
#   macro {fuse_xp_levels}
# @within
#   function test:smith/enter_fuse
#   function test:smith/fuse
data remove block ~ ~ ~ Items[{Slot:26b}]
$data modify block ~ ~ ~ Items append value {Slot:26b,id:"minecraft:lime_stained_glass_pane",count:1,components:{"minecraft:custom_name":{italic:0b,color:"green",text:"合成"},"minecraft:lore":[{italic:0b,color:"gray",text:"経験値 Lv$(fuse_xp_levels)"}],"minecraft:custom_data":{test:{button:1b}}}}
