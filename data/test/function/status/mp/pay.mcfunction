#> test:status/mp/pay
# #big_x test.temporary のMP(血の契約ならHP)を払う。足りなければ何も払わずに知らせて0、払えたら1を返す
# @context 払うプレイヤー
# @within
#   function test:action/weapon/pay
#   function test:battle/action/job_skill/handler/damage_cone
#   function test:battle/action/job_skill/handler/revive
#   function test:battle/action/weapon_skill/fire
#   function test:consumable/heal
#   function test:job/skill/handler/damage_cone
#   function test:job/skill/handler/revive
execute if function test:status/mp/spend run return 1
function test:status/mp/short
return 0
