#> test:battle/reward/flush
# test:tick から呼ぶ。
# バフの効果切れ(場から出たときなど)は手番の終わりを通らないので、test:battle/turn/proc_all と同じく
# その戦闘の参加者全員へ報酬を渡す。test:battle/reward/grant が保留の印を外すので、二重には渡らない
# @context 手番の外で倒れた戦闘中の敵(battle_reward_pending のまま、このtickの終わりに消える。at @s)
# @within
#   function test:battle/close/end
#   function test:tick

scoreboard players operation #flush_battle test.battle.id = @s test.battle.id
execute as @a[tag=battle_member] if score @s test.battle.id = #flush_battle test.battle.id run tag @s add battle_reward_recipient
function test:battle/reward/grant
tag @a remove battle_reward_recipient
