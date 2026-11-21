#> test:consumable/lore/heal_hp
# 消耗品の説明文に効果の1行を描く
# @input
#   macro {percent, flat}
#       effect/heal_hp と同じ引数
# @within function test:item/weapon/lore/consumable_effect

$function test:consumable/lore/heal {label:"HP",percent:$(percent),flat:$(flat)}
