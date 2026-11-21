#> test:magic/battle_allowed_effect_loop
# storage test: battle_magic_check.effects_queue (asset.magic.effectsの写し)を先頭から読み、
# battle:0bの宣言だけ test:magic/battle_allowed_effect_entry へ渡して#battle_magic_ok test.temporaryを更新する
# @within
#   function test:magic/battle_allowed
#   function test:magic/battle_allowed_effect_loop

execute unless data storage test: battle_magic_check.effects_queue[0] run return 0
data modify storage test: battle_magic_check.entry set from storage test: battle_magic_check.effects_queue[0]
data remove storage test: battle_magic_check.effects_queue[0]
execute if data storage test: battle_magic_check.entry{battle:0b} run function test:magic/battle_allowed_effect_entry with storage test: battle_magic_check.entry
function test:magic/battle_allowed_effect_loop
