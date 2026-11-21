#> test:smith/read_special_one
# @input
#   macro {id, bid, recipe}
#       特殊素材 / bid: その命中時のバフの id(無ければ "") / recipe: その右クリックの技の魔法構成(無ければ "")
# @within function test:smith/read_specials_loop
$execute unless data storage test: smith.cd.test.specials[{id:"$(id)"}] if data storage test: smith.cd.test.buff_on_hit[{id:"$(bid)"}] run data modify storage test: smith.cd.test.specials append value {id:"$(id)",lv:1}
$execute unless data storage test: smith.cd.test.specials[{id:"$(id)"}] if data storage test: smith.cd.test.weapon_action{recipe:"$(recipe)"} run data modify storage test: smith.cd.test.specials append value {id:"$(id)",lv:1}
