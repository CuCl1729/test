#> test:status/refresh
# test:status/update と同じだが、次のときは計算し直さない
# - プレイヤー以外(装備が無いので、召喚時の値をそのまま使う)
# - ターン制の戦闘中に、メインハンドに行動UIのアイテムを持っているとき(test:status/ui_in_hand)。武器の補正が
#   消えるので、手番の始め(test:battle/turn_start_player)に組み直した値を使う
# @context 計算する人
# @input
#   macro {status}
#       ステータス名
# @within
#   function test:attack/prepare_damage
#   function test:consumable/heal
#   function test:damage/pre_attack
#   function test:damage/pre_magic
#   function test:magic/pay
#   function test:magic/prepare_damage
#   function test:shield/aura_set

execute unless entity @s[type=player] run return 0
execute if function test:status/ui_in_hand run return 0
$function test:status/update {status:"$(status)"}
