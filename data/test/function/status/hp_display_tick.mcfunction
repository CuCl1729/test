#> test:status/hp_display_tick
# 頭上に騎乗させているtext_displayへ表示するHPバーの充填数・表示可否を計算して渡す
# test:arenaディメンション内では戦闘中(battle_member)のみ表示、それ以外の場所では常時表示する
# @context 敵1体(tag=enemy)
# @within
#   function test:consumable/heal
#   function test:tick

# 充填数 = 今のHP×10÷最大HP(test:status/hp_ratio。最大HPが内部で1億以上なら近似)。今のHPと最大HPは #hp_c / #hp_m に残る
scoreboard players set #hp_ratio test.temporary 0
scoreboard players set #hp_digits test.temporary 1
function test:status/hp_ratio
scoreboard players operation #hp_display_filled test.temporary = #hp_ratio test.temporary

scoreboard players set #hp_display_visible test.temporary 1
execute if dimension test:arena unless entity @s[tag=battle_member] run scoreboard players set #hp_display_visible test.temporary 0

execute on passengers run function test:status/hp_display_render
