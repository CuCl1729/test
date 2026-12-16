#> test:equip/drop/give
# レア度を3〜5で抽選して(rng のキー equip_drop_rare。人ごと)作って渡す。倒した敵のレベル(battle.temporary.level)が高いほど4・5が出やすい
# (サブステータスなどは test:asset/equip/apply がレア度に応じて人ごとに付ける)。
# 戦闘の報酬は配った直後にアリーナから戻されるので、足元に落とさずインベントリへ直接入れる(loot.context:"inventory")
# @context 報酬を受け取るプレイヤー
# @input
#   macro {id}
#       落ちた装備のid
# @within function test:equip/drop/give_loop

function test:equip/drop/rare
data modify storage test: loot.context set value "inventory"
$function test:asset/equip/apply {id:"$(id)"}
data remove storage test: loot.context
