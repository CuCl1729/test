#> test:battle/ui/attack_hover_show
# 敵が2体以上生存している場合のみ、
# 対象選択トロッコをあらかじめ召喚しておく(1体の場合は右クリックでこれまで通り即時攻撃するため何もしない)
# 範囲攻撃剣の自動全体攻撃は撤去し、アクティブスキル一覧から選ぶ形に変更したため、
# attackの挙動は武器に関わらず常に同じ(対象選択が必要かどうかは敵の数だけで決まる)
# 既にトロッコが出ている間は毎tick詰め直さない(選択中のスロット表示が巻き戻ってしまうため)
# @context 攻撃アイテム(鉄の剣)を持っているプレイヤー
# @within function test:battle/ui/skill_hover_tick

execute unless entity @e[tag=skill_minecart,distance=..3] run scoreboard players set #enemy_count test.temporary 0
execute unless entity @e[tag=skill_minecart,distance=..3] as @e[tag=battle_member,tag=enemy,distance=..64,scores={test.status.alive=1}] run scoreboard players add #enemy_count test.temporary 1

execute unless entity @e[tag=skill_minecart,distance=..3] if score #enemy_count test.temporary matches 2.. run scoreboard players set @s test.battle.target_max 1
execute unless entity @e[tag=skill_minecart,distance=..3] if score #enemy_count test.temporary matches 2.. run scoreboard players set @s test.battle.pending_target_action 1
execute unless entity @e[tag=skill_minecart,distance=..3] if score #enemy_count test.temporary matches 2.. run function test:battle/ui/target_minecart
