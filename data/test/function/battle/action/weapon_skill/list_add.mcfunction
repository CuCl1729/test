#> test:battle/action/weapon_skill/list_add
# battle_ws.one に形の名前を付けて battle_ws.out に積む。投射と範囲を併せ持つものは範囲(戦闘では敵全員へ)
# @within function test:battle/action/weapon_skill/list_loop
data modify storage test: battle_ws.form set value "aoe"
execute if data storage test: battle_ws.one.action.status.type_flags{self:1b} run data modify storage test: battle_ws.form set value "self"
execute if data storage test: battle_ws.one.action.status.type_flags{projectile:1b} unless data storage test: battle_ws.one.action.status.type_flags{aoe:1b} run data modify storage test: battle_ws.form set value "projectile"
data modify storage test: battle_ws.one.form set from storage test: battle_ws.form
function test:battle/action/weapon_skill/list_name with storage test: battle_ws
data modify storage test: battle_ws.out append from storage test: battle_ws.one
