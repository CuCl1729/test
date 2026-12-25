#> test:battle/enemy_ai/gimmick/magic
# 対象(one=乱数で選んだ1人 / all=全員)・魔法の名前。その属性の魔法でプレイヤーを攻撃する(魔法なので会心は出ない)。
# プレイヤーの魔法の処理(MP・反動・神秘)は敵に合わないので使わず、#damage は part/strike で作る
# @context 手番の敵
# @input
#   macro {element, power, target, label}
#       属性(physics/fire/…)・威力(攻撃力の何%)・
# @within function test:battle/enemy_ai/roll/act_gimmick

$function test:battle/enemy_ai/part/strike {element:"$(element)",power:$(power),target:"$(target)",label:"$(label)",fn:"magic_hit"}

function test:battle/turn_end
