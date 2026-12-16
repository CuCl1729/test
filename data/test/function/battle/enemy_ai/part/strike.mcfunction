#> test:battle/enemy_ai/part/strike
# その属性で攻撃力 × power% の #damage を作り(会心なし)、技の名前を出して、対象ごとに part/<fn> を呼ぶ。手番は終えない
# @context 手番の敵
# @input
#   macro {element, power, target, label, fn}
#       属性・威力(攻撃力の何%)・対象(one / all)・技の名前・当たった相手で呼ぶ part の関数
# @within
#   function test:battle/enemy_ai/gimmick/bite
#   function test:battle/enemy_ai/gimmick/magic
#   function test:battle/enemy_ai/gimmick/mist
#   function test:battle/enemy_ai/gimmick/squeeze
#   function test:battle/enemy_ai/part/target_all
#   function test:battle/enemy_ai/part/target_one

$function test:battle/enemy_ai/part/strike_damage {element:"$(element)",power:$(power)}

$tellraw @a[distance=..64] ["",{selector:"@s"},{text:" の$(label)！",color:light_purple}]

tag @s add battle_caster
scoreboard players operation #target_battle test.battle.id = @s test.battle.id
$function test:battle/enemy_ai/part/target_$(target) {fn:"$(fn)"}
tag @e remove battle_caster
