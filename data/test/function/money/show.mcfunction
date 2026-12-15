#> test:money/show
# #md = 口座の残高が変わった量。「<お金のアイコン> 口座 1230G(+50)」とアクションバーに出す
# @context プレイヤー
# @within
#   function test:money/add
#   function test:money/pay_bank
#   function test:npc/cart/act/withdraw

execute if score #md test.temporary matches 0.. run return run execute store success score @s test.ui.bar_shown run title @s actionbar [{text:"\uE080 ",color:"gold"},{text:"口座 ",color:"gray"},{score:{name:"@s",objective:"test.money"},color:"yellow"},{text:"G",color:"yellow"},{text:"(+",color:"green"},{score:{name:"#md",objective:"test.temporary"},color:"green"},{text:")",color:"green"}]
execute store success score @s test.ui.bar_shown run title @s actionbar [{text:"\uE080 ",color:"gold"},{text:"口座 ",color:"gray"},{score:{name:"@s",objective:"test.money"},color:"yellow"},{text:"G",color:"yellow"},{text:"(",color:"red"},{score:{name:"#md",objective:"test.temporary"},color:"red"},{text:")",color:"red"}]
