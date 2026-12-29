#> test:init/asset/research/generated/aspects
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 相(スプレッドシートの「相」「分解」タブ)。asset.aspects = [{id, label, color, mix?}]、asset.aspect_mix."<a>+<b>" = 混ぜてできる相、
# asset.aspect_item."<m:素材 / o:原石 / v:アイテム>" = 1個を分解して取れる相。量は人ごとの得点 test.aspect.<id>(test:aspect/)
# @within function test:init/**

data modify storage test: asset.aspects set value []
data modify storage test: asset.aspect_mix set value {}
data modify storage test: asset.aspect_item set value {}
scoreboard objectives add test.aspect.fire dummy
data modify storage test: asset.aspects append value {id:"fire",label:"火",color:"red"}
scoreboard objectives add test.aspect.water dummy
data modify storage test: asset.aspects append value {id:"water",label:"水",color:"aqua"}
scoreboard objectives add test.aspect.wood dummy
data modify storage test: asset.aspects append value {id:"wood",label:"木",color:"green"}
scoreboard objectives add test.aspect.metal dummy
data modify storage test: asset.aspects append value {id:"metal",label:"金",color:"gray"}
scoreboard objectives add test.aspect.earth dummy
data modify storage test: asset.aspects append value {id:"earth",label:"土",color:"gold"}
scoreboard objectives add test.aspect.sun dummy
data modify storage test: asset.aspects append value {id:"sun",label:"日",color:"yellow"}
scoreboard objectives add test.aspect.moon dummy
data modify storage test: asset.aspects append value {id:"moon",label:"月",color:"blue"}
data modify storage test: asset.aspect_mix."fire+wood" set value "light"
data modify storage test: asset.aspect_mix."wood+fire" set value "light"
scoreboard objectives add test.aspect.light dummy
data modify storage test: asset.aspects append value {id:"light",label:"明",color:"yellow",mix:["fire","wood"]}
data modify storage test: asset.aspect_mix."fire+metal" set value "thunder"
data modify storage test: asset.aspect_mix."metal+fire" set value "thunder"
scoreboard objectives add test.aspect.thunder dummy
data modify storage test: asset.aspects append value {id:"thunder",label:"雷",color:"light_purple",mix:["fire","metal"]}
data modify storage test: asset.aspect_mix."fire+sun" set value "force"
data modify storage test: asset.aspect_mix."sun+fire" set value "force"
scoreboard objectives add test.aspect.force dummy
data modify storage test: asset.aspects append value {id:"force",label:"力",color:"red",mix:["fire","sun"]}
data modify storage test: asset.aspect_mix."water+wood" set value "life"
data modify storage test: asset.aspect_mix."wood+water" set value "life"
scoreboard objectives add test.aspect.life dummy
data modify storage test: asset.aspects append value {id:"life",label:"命",color:"green",mix:["water","wood"]}
data modify storage test: asset.aspect_mix."water+sun" set value "wind"
data modify storage test: asset.aspect_mix."sun+water" set value "wind"
scoreboard objectives add test.aspect.wind dummy
data modify storage test: asset.aspects append value {id:"wind",label:"風",color:"aqua",mix:["water","sun"]}
data modify storage test: asset.aspect_mix."wood+moon" set value "venom"
data modify storage test: asset.aspect_mix."moon+wood" set value "venom"
scoreboard objectives add test.aspect.venom dummy
data modify storage test: asset.aspects append value {id:"venom",label:"毒",color:"dark_green",mix:["wood","moon"]}
data modify storage test: asset.aspect_mix."metal+earth" set value "guard"
data modify storage test: asset.aspect_mix."earth+metal" set value "guard"
scoreboard objectives add test.aspect.guard dummy
data modify storage test: asset.aspects append value {id:"guard",label:"守",color:"gray",mix:["metal","earth"]}
data modify storage test: asset.aspect_mix."earth+moon" set value "weight"
data modify storage test: asset.aspect_mix."moon+earth" set value "weight"
scoreboard objectives add test.aspect.weight dummy
data modify storage test: asset.aspects append value {id:"weight",label:"重",color:"gold",mix:["earth","moon"]}
data modify storage test: asset.aspect_mix."sun+moon" set value "void"
data modify storage test: asset.aspect_mix."moon+sun" set value "void"
scoreboard objectives add test.aspect.void dummy
data modify storage test: asset.aspects append value {id:"void",label:"空",color:"dark_purple",mix:["sun","moon"]}
data modify storage test: asset.aspect_mix."life+light" set value "soul"
data modify storage test: asset.aspect_mix."light+life" set value "soul"
scoreboard objectives add test.aspect.soul dummy
data modify storage test: asset.aspects append value {id:"soul",label:"魂",color:"white",mix:["life","light"]}
data modify storage test: asset.aspect_mix."void+wind" set value "time"
data modify storage test: asset.aspect_mix."wind+void" set value "time"
scoreboard objectives add test.aspect.time dummy
data modify storage test: asset.aspects append value {id:"time",label:"時",color:"blue",mix:["void","wind"]}
data modify storage test: asset.aspect_mix."void+thunder" set value "bind"
data modify storage test: asset.aspect_mix."thunder+void" set value "bind"
scoreboard objectives add test.aspect.bind dummy
data modify storage test: asset.aspects append value {id:"bind",label:"結",color:"dark_aqua",mix:["void","thunder"]}
data modify storage test: asset.aspect_item."m:bone" set value [{id:"earth",label:"土",color:"gold",n:1},{id:"moon",label:"月",color:"blue",n:1}]
data modify storage test: asset.aspect_item."m:goblin_hide" set value [{id:"earth",label:"土",color:"gold",n:1},{id:"wood",label:"木",color:"green",n:1}]
data modify storage test: asset.aspect_item."m:mana_shard" set value [{id:"sun",label:"日",color:"yellow",n:1},{id:"moon",label:"月",color:"blue",n:1}]
data modify storage test: asset.aspect_item."m:iron_catalyst" set value [{id:"metal",label:"金",color:"gray",n:2}]
data modify storage test: asset.aspect_item."m:diamond_catalyst" set value [{id:"light",label:"明",color:"yellow",n:2}]
data modify storage test: asset.aspect_item."m:aoe_core" set value [{id:"void",label:"空",color:"dark_purple",n:4}]
data modify storage test: asset.aspect_item."m:poison_fang" set value [{id:"venom",label:"毒",color:"dark_green",n:3}]
data modify storage test: asset.aspect_item."m:copper_ingot" set value [{id:"metal",label:"金",color:"gray",n:2}]
data modify storage test: asset.aspect_item."m:pure_copper" set value [{id:"metal",label:"金",color:"gray",n:3}]
data modify storage test: asset.aspect_item."m:iron_ingot" set value [{id:"metal",label:"金",color:"gray",n:2}]
data modify storage test: asset.aspect_item."m:steel" set value [{id:"metal",label:"金",color:"gray",n:4},{id:"fire",label:"火",color:"red",n:1}]
data modify storage test: asset.aspect_item."m:slag" set value [{id:"fire",label:"火",color:"red",n:1}]
data modify storage test: asset.aspect_item."m:stone_dust" set value [{id:"earth",label:"土",color:"gold",n:1}]
data modify storage test: asset.aspect_item."m:herb_leaf" set value [{id:"wood",label:"木",color:"green",n:1}]
data modify storage test: asset.aspect_item."m:medicinal_root" set value [{id:"fire",label:"火",color:"red",n:2},{id:"wood",label:"木",color:"green",n:1}]
data modify storage test: asset.aspect_item."m:twig" set value [{id:"wood",label:"木",color:"green",n:1}]
data modify storage test: asset.aspect_item."m:flower_petal" set value [{id:"wood",label:"木",color:"green",n:1},{id:"sun",label:"日",color:"yellow",n:2}]
data modify storage test: asset.aspect_item."m:small_fish" set value [{id:"water",label:"水",color:"aqua",n:1}]
data modify storage test: asset.aspect_item."m:big_fish" set value [{id:"water",label:"水",color:"aqua",n:2}]
data modify storage test: asset.aspect_item."m:night_fish" set value [{id:"water",label:"水",color:"aqua",n:1},{id:"moon",label:"月",color:"blue",n:2}]
data modify storage test: asset.aspect_item."m:earth_essence" set value [{id:"earth",label:"土",color:"gold",n:3}]
data modify storage test: asset.aspect_item."m:water_essence" set value [{id:"water",label:"水",color:"aqua",n:3}]
data modify storage test: asset.aspect_item."m:stick" set value [{id:"wood",label:"木",color:"green",n:1}]
data modify storage test: asset.aspect_item."m:serpent_scale" set value [{id:"water",label:"水",color:"aqua",n:2},{id:"earth",label:"土",color:"gold",n:2}]
data modify storage test: asset.aspect_item."m:serpent_gland" set value [{id:"venom",label:"毒",color:"dark_green",n:3}]
data modify storage test: asset.aspect_item."m:bone_powder" set value [{id:"earth",label:"土",color:"gold",n:1},{id:"moon",label:"月",color:"blue",n:1}]
data modify storage test: asset.aspect_item."m:bone_char" set value [{id:"fire",label:"火",color:"red",n:2}]
data modify storage test: asset.aspect_item."m:clean_hide" set value [{id:"earth",label:"土",color:"gold",n:1},{id:"wood",label:"木",color:"green",n:1}]
data modify storage test: asset.aspect_item."m:wet_leather" set value [{id:"earth",label:"土",color:"gold",n:1},{id:"wood",label:"木",color:"green",n:2}]
data modify storage test: asset.aspect_item."m:leather" set value [{id:"earth",label:"土",color:"gold",n:1},{id:"wood",label:"木",color:"green",n:3}]
data modify storage test: asset.aspect_item."m:mana_powder" set value [{id:"sun",label:"日",color:"yellow",n:1},{id:"moon",label:"月",color:"blue",n:1}]
data modify storage test: asset.aspect_item."m:washed_mana" set value [{id:"sun",label:"日",color:"yellow",n:1},{id:"moon",label:"月",color:"blue",n:1}]
data modify storage test: asset.aspect_item."m:pure_mana" set value [{id:"sun",label:"日",color:"yellow",n:2},{id:"moon",label:"月",color:"blue",n:2}]
data modify storage test: asset.aspect_item."m:mana_crystal" set value [{id:"sun",label:"日",color:"yellow",n:3},{id:"moon",label:"月",color:"blue",n:3}]
data modify storage test: asset.aspect_item."m:strong_poison" set value [{id:"venom",label:"毒",color:"dark_green",n:4}]
data modify storage test: asset.aspect_item."m:clean_scale" set value [{id:"water",label:"水",color:"aqua",n:2},{id:"earth",label:"土",color:"gold",n:3}]
data modify storage test: asset.aspect_item."m:hot_serpent_steel" set value [{id:"metal",label:"金",color:"gray",n:8},{id:"fire",label:"火",color:"red",n:4}]
data modify storage test: asset.aspect_item."m:serpent_steel" set value [{id:"metal",label:"金",color:"gray",n:10},{id:"guard",label:"守",color:"gray",n:2}]
data modify storage test: asset.aspect_item."o:copper" set value [{id:"metal",label:"金",color:"gray",n:1},{id:"earth",label:"土",color:"gold",n:1}]
data modify storage test: asset.aspect_item."o:iron" set value [{id:"metal",label:"金",color:"gray",n:1},{id:"earth",label:"土",color:"gold",n:1}]
data modify storage test: asset.aspect_item."v:minecraft:coal" set value [{id:"fire",label:"火",color:"red",n:1}]
data modify storage test: asset.aspect_item."v:minecraft:wheat" set value [{id:"wood",label:"木",color:"green",n:1}]
data modify storage test: asset.aspect_item."v:minecraft:carrot" set value [{id:"wood",label:"木",color:"green",n:1}]
data modify storage test: asset.aspect_item."v:minecraft:potato" set value [{id:"earth",label:"土",color:"gold",n:1}]
data modify storage test: asset.aspect_item."v:minecraft:beetroot" set value [{id:"wood",label:"木",color:"green",n:1}]
