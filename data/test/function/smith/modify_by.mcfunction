#> test:smith/modify_by
# 改造の種類を選ぶ。うまくいったら #sm_ok を1にする
# @input
#   macro {kind}
#       スロット10の素材の id
# @within function test:smith/modify
$execute if data storage test: asset.material.$(kind){role:"special"} run return run function test:smith/mod_special {id:"$(kind)"}
$execute if data storage test: asset.material.$(kind).modify{kind:"element"} run return run function test:smith/mod_element with storage test: asset.material.$(kind).modify
$execute if data storage test: asset.material.$(kind).modify{kind:"reroll"} run return run function test:smith/mod_regrow
function test:smith/refuse {msg:"この素材では改造できない"}
