#> test:smith/read_action_special
# どの特殊素材の技かを smith.act.special に書く(見つからなければ書かない)
# @input
#   macro {recipe}
#       技の魔法構成
# @within function test:smith/read_actions
$data modify storage test: smith.act.special set from storage test: asset.action.materials[{trigger:"right_click",recipe:"$(recipe)"}].id
