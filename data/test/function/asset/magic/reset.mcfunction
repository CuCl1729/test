#> test:asset/magic/reset
# @within
#   function test:asset/magic/run
#   function test:battle/action/skill_cast/build
#   function test:magic/crafter/stage_assemble
#   function test:magic/crafter/stage_close
#   function test:magic/crafter/stage_link
data remove storage test: magic.loot
data modify storage test: magic.loot.name set value [""]

scoreboard players set #cost test.temporary 0
scoreboard players set #atk_stack test.temporary 0

# タイプの組み合わせ検証と、順序非依存に合算する数値の集計用
scoreboard players set #delivery_count test.temporary 0
scoreboard players set #range_stack test.temporary 0
scoreboard players set #radius_bonus test.temporary 0

# バフ/デバフを付与する効果の重ねがけカウンタ
scoreboard players set #atk_up_stack test.temporary 0
scoreboard players set #poison_stack test.temporary 0
scoreboard players set #speed_up_stack test.temporary 0
scoreboard players set #jump_up_stack test.temporary 0
