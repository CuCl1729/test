#> test:battle/action/skill_cast/prepare_damage
# 組み立て済みのmagic.playerから魔法ダメージを計算し、#damage系スコアへ載せる
# (投射・範囲どちらの詠唱でも使う共通処理)
# @context 詠唱者
# @within
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_projectile

# 魔法の与ダメ補正・神秘(effect_damage)もリアルタイムと同じ test:magic/prepare_damage で計算する
function test:magic/prepare_damage

# 防具のセット効果(magic_cast)。#damageへ写す前に詠唱者の属性ダメージをいじれる(リアルタイムのmagic/と同じ)
execute if entity @s[type=player] unless data storage test: magic.player.data.action{kind:"weapon"} run function test:equip/event {event:"magic_cast"}

function test:damage/set/copy {from:"@s",to:"#damage"}
function test:damage/set/crit

# ダメージのルート。武器の技(magic.player.data.action が武器の控え)は武器のルート: 物理ダメージを残し、
# 会心率・会心ダメージ・貫通は控え(test:action/weapon/snapshot)のものを使う。それ以外は魔法のルート(会心なし)
scoreboard players set #battle_route test.temporary 0
execute if data storage test: magic.player.data.action{kind:"weapon"} run function test:battle/action/skill_cast/route_weapon
