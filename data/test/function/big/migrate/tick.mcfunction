#> test:big/migrate/tick
# 大きな数にする前の古い32bitの得点(test.status.hp)を持っている相手を、それぞれ1度だけ hi/lo へ移す。
# 古いHPを持つのは init/player を通ったプレイヤーと召喚された敵だけで、移した後は誰も持たないので、移し終われば選ぶだけで済む
# (後からログインした人・読み込まれた敵もここで拾う)。@e は死亡画面のプレイヤーを拾わないので、プレイヤーは @a で選ぶ
# @within
#   function test:load
#   function test:tick

execute as @a[scores={test.status.hp=..2147483647}] run function test:big/migrate/
execute as @e[type=!player,scores={test.status.hp=..2147483647}] run function test:big/migrate/
