#> test:battle/action/attack_hit
# 攻撃者は一時タグbattle_attackerで参照する。範囲攻撃で複数体を
# 同時にループ処理する場合でも、対象ごとに個別のダメージ計算・メッセージ表示を行うための共通処理
# @context ダメージを受ける対象(1体)
# @within function test:battle/ui/item_select

function test:damage/

function test:damage/total

tellraw @a[distance=..64] ["",{selector:"@e[tag=battle_attacker,limit=1]"},{text:" の攻撃！ ",color:gray},{selector:"@s"},{text:" に",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:red},{text:"ダメージ！",color:gray}]

execute if entity @s[tag=enemy,scores={test.status.alive=0}] run tellraw @a[distance=..64] ["",{selector:"@s"},{text:"を倒した！",color:gold}]

# 攻撃者が「命中時に付与するバフ」を持っていれば対象へ付与する
function test:battle/action/attack_hit_buff
function test:enchant/battle_hit_fx
