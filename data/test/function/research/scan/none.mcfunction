#> test:research/scan/none
# 視線の先も左手も、観測の一覧に無い
# @context プレイヤー
# @within function test:research/scan/use

data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.research.scan_target set value ""
execute store success score @s test.ui.bar_shown run title @s actionbar {text:"調べられない",color:"gray"}
