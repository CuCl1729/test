#> test:battle/action/flee_grace
# 逃げた直後の猶予を始める。定数 flee_grace 秒の間はフィールドの敵に触れられても戦闘にならない
# (猶予の残りは test.battle.flee_wait を負の tick 数から数え上げる。test:battle/action/flee_wait が 0 で印を外す)
# @context 逃げてフィールドに戻ったプレイヤー
# @within
#   function test:battle/action/flee
#   function test:battle/action/flee_away
#   function test:battle/action/flee_move

tag @s remove flee_pending
tag @s add flee_safe
execute store result score @s test.battle.flee_wait run data get storage test: asset.config.flee_grace -20
