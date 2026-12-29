#> test:altar/hint
# @context 祭壇の近くの人
# @input
#   macro {name, n}
# @within function test:altar/offer
$function test:ui/bar/say {msg:[{text:"$(name) ",color:"gray"},{score:{name:"#altar_main",objective:"test.temporary"},color:"white"},{text:"/$(n)  ",color:"white"},{text:"Lv.",color:"gray"},{score:{name:"#altar_lv",objective:"test.temporary"},color:"white"}]}
