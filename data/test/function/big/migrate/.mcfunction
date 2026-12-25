#> test:big/migrate/
# 大きな数にする前の古い32bitの得点を hi/lo へ移し、HPバーの古い控えを消し、生きているかをそろえる。
# 古い名前を書いてよいのはこのフォルダだけ(tools/bignum/check-old-names.cjs)。消すのは test:uninstall。
# プレイヤーは移した部品から能力値を組み直す(装備の集計も移してあるので、持ち物が変わるのを待たずに正しい値になる)。
# バフの台帳も大きな数の形(version 5)へ直す
# @context 古い test.status.hp を持つ相手
# @within function test:big/migrate/tick

function test:big/migrate/stat {s:"atk"}
function test:big/migrate/stat {s:"def"}
function test:big/migrate/stat {s:"hp_max"}
function test:big/migrate/stat {s:"mp_max"}
function test:big/migrate/stat {s:"hp_regene"}
function test:big/migrate/stat {s:"mp_regene"}
function test:big/migrate/one {n:"test.status.hp"}
function test:big/migrate/one {n:"test.status.mp"}
execute on passengers run scoreboard players reset @s test.hp_display.cur
execute on passengers run scoreboard players reset @s test.hp_display.max

function test:status/hp/sync
execute if entity @s[type=player] run function test:job/refresh_bonus
execute unless entity @s[type=!player,tag=!buffed] run function #oh_my_dat:please
execute unless entity @s[type=!player,tag=!buffed] run function test:buff/migrate_big/run
