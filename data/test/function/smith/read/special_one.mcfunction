#> test:smith/read/special_one
# @input
#   macro {id, bid, recipe}
#       特殊素材 / bid: その命中時のバフの id(無ければ "") / recipe: その右クリックの技の魔法構成(無ければ "")
# @within function test:smith/read/specials_loop
$execute unless data storage test: smith.hq[{id:"$(bid)"}] unless data storage test: smith.cd.test.weapon_action{recipe:"$(recipe)"} run return 0
$data modify storage test: smith.cd.test.specials append value {id:"$(id)",lv:1}
# 同じバフを付ける素材が2つあるので、読んだ分は消して2つ目が拾わないようにする
$data remove storage test: smith.hq[{id:"$(bid)"}]
