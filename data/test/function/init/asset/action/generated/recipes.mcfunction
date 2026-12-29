#> test:init/asset/action/generated/recipes
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 信頼済みの組み立て列(スプレッドシートの「魔法構成」タブ)。魔法台を介さずコード側(武器の核など)が使う
# magic_recipe。asset.action.recipes.<id> = {build:[要素id…], settings:[{stage:{<上書き>}, cost?, link?:{params, cost?}}…]}
# build は段ごとの要素(重ねがけ含む)とつなぎを順に並べたもの。settings は段の順(つなぎは直前の段のsettingsに入る)
# @within function test:init/**

data modify storage test: asset.action.recipes set value {}
data modify storage test: asset.action.recipes.core_cone set value {build:["aoe"],settings:[]}
data modify storage test: asset.action.recipes.core_cone.settings append value {stage:{}}
data modify storage test: asset.action.recipes.core_cone.settings[-1].stage.aoe.shape set value "cone"
data modify storage test: asset.action.recipes.core_cone.settings[-1].stage.aoe.half_angle set value 45
data modify storage test: asset.action.recipes.core_cone.settings[-1].cost set value 20
data modify storage test: asset.action.recipes.paladin_aegis set value {build:["aoe","shield"],settings:[]}
data modify storage test: asset.action.recipes.paladin_aegis.settings append value {stage:{}}
data modify storage test: asset.action.recipes.paladin_aegis.settings[-1].stage.shield.ref set value "def"
data modify storage test: asset.action.recipes.paladin_aegis.settings[-1].stage.shield.percent set value 150
data modify storage test: asset.action.recipes.paladin_aegis.settings[-1].stage.shield.flat set value 0
data modify storage test: asset.action.recipes.blade_bolt set value {build:["projectile"],settings:[]}
data modify storage test: asset.action.recipes.blade_bolt.settings append value {stage:{}}
data modify storage test: asset.action.recipes.blade_bolt.settings[-1].cost set value 0
