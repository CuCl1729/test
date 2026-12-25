#> test:projectile/move
# 武器弾(data.action.kind="weapon")はtest:action/weapon/groupで包んでから本体(test:projectile/move/body)を呼ぶ。
# 着弾が引き起こす直後の段(子AoE/連鎖)がすべて終わってから一度だけ戦闘を開始するための入れ子スコープ。
# 純粋な投射魔法はそのまま本体を呼ぶ
# 当てるバフの付与者の場面(test:projectile/move/body が置く)。途中で抜けても必ずここで閉じる
# @within
#   function test:projectile/
#   function test:tick
function test:buff/from/push
execute if data entity @s data.action{kind:"weapon"} run function test:action/weapon/group {body:"test:projectile/move/body"}
execute unless data entity @s data.action{kind:"weapon"} run function test:projectile/move/body
function test:buff/from/end
