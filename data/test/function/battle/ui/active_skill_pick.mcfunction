#> test:battle/ui/active_skill_pick
# @macro i: 一覧の添字(0から)。その1件を storage test: skill_list_pick に写す(無ければ {kind:""} のまま)
$data modify storage test: skill_list_pick set from entity @n[tag=battle_marker,distance=..64] data.turn.active_skill_slot[$(i)]
