#> test:damage/set/scale
# who の6属性のダメージを #big_p test.temporary %にする
# @context 任意(who の @s になる人)
# @input
#   macro {who}
#       "@s" か "#damage"
# @within
#   function test:action/weapon/use
#   function test:battle/action/skill_cast/arc_hit_loop
#   function test:battle/action/weapon_skill/fire
#   function test:enchant/battle/target_hit
#   function test:enchant/weapon/damage
#   function test:magic/arc/jump
$function test:damage/el_pct {who:"$(who)",el:"physics"}
$function test:damage/el_pct {who:"$(who)",el:"fire"}
$function test:damage/el_pct {who:"$(who)",el:"water"}
$function test:damage/el_pct {who:"$(who)",el:"wood"}
$function test:damage/el_pct {who:"$(who)",el:"metal"}
$function test:damage/el_pct {who:"$(who)",el:"earth"}
