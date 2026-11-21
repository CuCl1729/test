#> test:smith/read_action_special
# @macro recipe: 技の魔法構成。どの特殊素材の技かを smith.act.special に書く(見つからなければ書かない)
$data modify storage test: smith.act.special set from storage test: asset.action.materials[{trigger:"right_click",recipe:"$(recipe)"}].id
