#> test:magic/projectile/touch
# @s = 次の段が「接触で」の弾(at @s)。@macro radius: 起動する距離(ほかのキーも渡ってくるが使わない)。
# 戦闘に入っていない敵が radius 以内に来たら #proj_touch を 1 にする(プレイヤーには反応しない。撃った本人に反応しないため)
$execute store success score #proj_touch test.temporary if entity @e[tag=enemy,tag=!battle_member,distance=..$(radius)]
