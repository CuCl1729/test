#> test:battle/grant_vanilla_exp
# @context 報酬を受け取るプレイヤー
# @input
#   macro {vanilla_exp}
#       倒した敵のバニラの経験値(ポイント。1以上)
# @within function test:battle/grant_reward_to_player
$xp add @s $(vanilla_exp) points
