#> test:battle/action/flee_away
# 逃げて戦闘が終わったら、一番近い敵の戻り先の方を向かせ、離す処理を待つ印(flee_pending)を付ける。
# 戻った直後は周りがまだ読み込まれておらず、敵もブロックも見えないので、離すのは test:battle/action/flee_move が読み込みを待ってから行う
# @context 逃げてフィールドに戻ったプレイヤー(その場で)
# @within function test:battle/action/flee

execute unless data storage test: flee_work.e run return run function test:battle/action/flee_grace
function test:battle/action/flee_face with storage test: flee_work.e
tag @s add flee_pending
tag @s add flee_safe
scoreboard players set @s test.battle.flee_wait 0
