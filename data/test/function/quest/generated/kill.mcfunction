#> test:quest/generated/kill
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 討伐の段階(test:battle/grant_reward から。報酬を受け取る人は tag=battle_reward_recipient)
# @context 倒した敵
# @within
#   function test:battle/grant_reward
#   function test:tick

execute if entity @s[tag=goblin] run function test:quest/kill_hit {id:"herb",stage:1,need:3,main:0b}
