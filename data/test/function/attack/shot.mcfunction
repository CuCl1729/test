#> test:attack/shot
# 特殊合成の「通常攻撃と一緒に弾も出る」(武器の test.shot)。武器の右クリックの技と同じ道で撃つ。
# 弾が当たっても test:attack/ は通らないので、弾が弾を呼ぶことは無い
# @context 通常攻撃をしたプレイヤー(戦闘中を除く)
# @within function test:attack/

data remove storage test: weapon_use
data modify storage test: weapon_use.entry set from storage test: attack.player.test.shot
function test:action/weapon/use
data remove storage test: weapon_use
