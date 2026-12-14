#> test:attack/hit_buff
# 武器が「命中時に付与するバフ」を持っていれば付与する
#
# 武器のcustom_dataはtest:attack/prepareが storage test: attack.player へ載せてあるので、
# ここでメインハンドを読み直す必要はない(1振りで複数体に当たる範囲攻撃でも同じ値を使える)
#
# attack.player は custom_data を丸ごと写したものなので、武器のフラグ類は test.* の下にある
# (custom_data.weapon[] のような直下の値と混同しないこと)
# @context ダメージを受けた対象(リアルタイム)
# @within
#   function test:attack/hit_apply
#   function test:magic/hit

execute unless entity @s[scores={test.status.alive=1}] run return 0

data modify storage test: buff_work.pending set value []
execute if data storage test: attack.player.test.buff_on_hit[0] run data modify storage test: buff_work.pending set from storage test: attack.player.test.buff_on_hit

execute if data storage test: buff_work.pending[0] run function test:buff/apply_list

# 攻撃したプレイヤーの防具のセット効果(attack_hit)。攻撃者はtest:attack/damageがdamage_attackerタグで示している
tag @s add equip_event_target
execute as @a[tag=damage_attacker,limit=1] run function test:equip/event {event:"attack_hit"}
tag @s remove equip_event_target
