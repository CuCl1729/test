#> test:smith/modify/special
# もう持っていればレベルを1上げ(上限で断る)、無ければレベル1で足す。
# 命中時のものは test:smith/write が記録とレベルから test.buff_on_hit を作り直す。右クリックの技は一覧に1つ足す
# (今ある技はそのまま。技はいくつでも持てて、右クリックで全部が発動する)
# @input
#   macro {id}
#       特殊素材
# @within function test:smith/modify/by
$data modify storage test: smith.sp set from storage test: asset.action.materials[{id:"$(id)"}]
execute unless data storage test: smith.sp.trigger run return run function test:smith/refuse {msg:"効果の無い素材"}
$execute if data storage test: smith.cd.test.specials[{id:"$(id)"}] run return run function test:smith/modify/special_up {id:"$(id)"}
execute if data storage test: smith.sp{trigger:"right_click"} store result score #sm_ok test.temporary run function test:smith/modify/special_action
execute if data storage test: smith.sp{trigger:"right_click"} if score #sm_ok test.temporary matches 0 run return run function test:smith/refuse {msg:"技を作れなかった"}
$data modify storage test: smith.cd.test.specials append value {id:"$(id)",lv:1}
scoreboard players set #sm_ok test.temporary 1
