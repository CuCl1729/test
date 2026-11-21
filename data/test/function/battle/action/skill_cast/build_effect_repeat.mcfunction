#> test:battle/action/skill_cast/build_effect_repeat
# #effect_repeatの回数だけアセット関数を呼ぶ再帰
# @input
#   macro {id, folder}
#       効果id と アセット関数の置き場所
# @within
#   function test:battle/action/skill_cast/build_effect
#   function test:battle/action/skill_cast/build_effect_repeat

$function test:asset/magic/run {id:"$(id)",folder:"$(folder)"}

scoreboard players remove #effect_repeat test.temporary 1
$execute if score #effect_repeat test.temporary matches 1.. run function test:battle/action/skill_cast/build_effect_repeat {id:"$(id)",folder:"$(folder)"}
