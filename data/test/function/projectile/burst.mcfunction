#> test:projectile/burst
# その地点を中心に円状へ効果を出す
# (#damage系は呼び出し元のprojectile/moveが投射体の値から設定済み)
# 弾を消すかどうかはここでは決めない。呼び出したハンドラが#event_resultで指示する
# (「爆発するが弾は残って跳ね返る」といった挙動も書けるようにするため)
# @context 範囲タイプと組み合わせた投射体
# @within
#   function test:projectile/on/expire/aoe
#   function test:projectile/on/hit_block/aoe
#   function test:projectile/on/hit_entity/aoe

scoreboard players operation #aoe_radius test.temporary = @s test.aoe_radius

# 投射体が運んできたバフ一覧を振り分けておく(配布はmagic/aoe/applyとmagic/hitが行う)
function test:projectile/prepare_buff

# 投射タイプは攻撃系の効果しか組み合わせられないため、着弾では回復もシールドも行わない
scoreboard players set #aoe_heal test.temporary 0
scoreboard players set #aoe_shield test.temporary 0
scoreboard players set #aoe_revive test.temporary 0

# 爆風(効果 blast)は投射体が運んできた速さと、この爆発の半径で
data remove storage test: magic_blast
execute if data entity @s data.blast run data modify storage test: magic_blast set from entity @s data.blast
execute if data entity @s data.blast store result storage test: magic_blast.radius int 1 run scoreboard players get #aoe_radius test.temporary

# 着弾の円は旧剣AoEの扇形ではないため、storage test: magic.playerが別の詠唱で
# 上書きされていても誤って拾わないよう常に0にしておく
scoreboard players set #aoe_weapon_cone test.temporary 0

execute at @s run function test:magic/aoe/scan
execute at @s run function test:magic/aoe/apply
