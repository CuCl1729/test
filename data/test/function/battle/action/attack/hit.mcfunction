#> test:battle/action/attack/hit
# 攻撃者は一時タグbattle_attackerで参照する。範囲攻撃で複数体を
# 同時にループ処理する場合でも、対象ごとに個別のダメージ計算・メッセージ表示を行うための共通処理
# @context ダメージを受ける対象(1体)
# @within function test:battle/action/attack/shot

function test:battle/action/deal {by:"battle_attacker",verb:" の攻撃！ ",verb_color:"gray",color:"red"}

# 攻撃者が「命中時に付与するバフ」を持っていれば対象へ付与する
function test:battle/action/attack/hit_buff
function test:enchant/battle/hit_fx
