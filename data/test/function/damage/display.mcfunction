#> test:damage/display
# 攻撃者は一時タグdamage_attackerで参照する
# 攻撃者の設定(test.settings.damage_display: 1=チャット 2=頭上ポップアップ 3=両方)に応じて表示する
# (プレイヤーが敵に与えるダメージのみ表示するため、対象が敵でなければ何もしない)
# @context ダメージを受けた対象
# @input
#   macro {verb}
#       メッセージの文言(剣は" の攻撃！ "、魔法は" の魔法！ ")
# @within
#   function test:attack/hit_apply
#   function test:battle/action/job_skill/hit_one
#   function test:magic/hit

execute unless entity @s[tag=enemy] run return 0

function test:damage/total

# ダメージを伴わない魔法(バフ/デバフや回復だけを選んだ範囲魔法など)でも命中判定はここを通るため、
# 実際に1も削れていなければ「0ダメージ！」を出さずに黙って終わる。
# 100で割る前の合計で判定するのは、表示上0になるだけの小ダメージまで消してしまわないようにするため
execute if score #total_damage test.big.hi matches ..-1 run return 0
execute if score #total_damage test.big.hi matches 0 if score #total_damage test.big.lo matches 0 run return 0

$execute if score @e[tag=damage_attacker,limit=1] test.settings.damage_display matches 1 at @s if dimension test:arena run tellraw @a[distance=..64] ["",{selector:"@e[tag=damage_attacker,limit=1]"},{text:"$(verb)",color:gray},{selector:"@s"},{text:" に",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:red},{text:"ダメージ！",color:gray}]
$execute if score @e[tag=damage_attacker,limit=1] test.settings.damage_display matches 1 at @s unless dimension test:arena run tellraw @a[distance=..32] ["",{selector:"@e[tag=damage_attacker,limit=1]"},{text:"$(verb)",color:gray},{selector:"@s"},{text:" に",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:red},{text:"ダメージ！",color:gray}]
$execute if score @e[tag=damage_attacker,limit=1] test.settings.damage_display matches 3 at @s if dimension test:arena run tellraw @a[distance=..64] ["",{selector:"@e[tag=damage_attacker,limit=1]"},{text:"$(verb)",color:gray},{selector:"@s"},{text:" に",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:red},{text:"ダメージ！",color:gray}]
$execute if score @e[tag=damage_attacker,limit=1] test.settings.damage_display matches 3 at @s unless dimension test:arena run tellraw @a[distance=..32] ["",{selector:"@e[tag=damage_attacker,limit=1]"},{text:"$(verb)",color:gray},{selector:"@s"},{text:" に",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:red},{text:"ダメージ！",color:gray}]

execute if score @e[tag=damage_attacker,limit=1] test.settings.damage_display matches 2 at @s run function test:damage/display_pop
execute if score @e[tag=damage_attacker,limit=1] test.settings.damage_display matches 3 at @s run function test:damage/display_pop
