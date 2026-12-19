#> test:magic/arc/scale
# who の6属性のダメージ test.<属性>_damage.hi / lo を #arc_p test.temporary %にする
# @input
#   macro {who}
#       投射体なら "@s"、ターン制なら "#damage"
# @within
#   function test:battle/action/skill_cast/arc_hit_loop
#   function test:magic/arc/jump
$function test:magic/arc/scale_el {who:"$(who)",el:"physics"}
$function test:magic/arc/scale_el {who:"$(who)",el:"fire"}
$function test:magic/arc/scale_el {who:"$(who)",el:"water"}
$function test:magic/arc/scale_el {who:"$(who)",el:"wood"}
$function test:magic/arc/scale_el {who:"$(who)",el:"metal"}
$function test:magic/arc/scale_el {who:"$(who)",el:"earth"}
