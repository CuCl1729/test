#> test:battle/ui/active_skill_minecart_populate_loop
# acp.q を先頭から見て、今のページ(#acp_from 以上 #acp_to 未満)のものをスロット(添字 − #acp_from)に置く
# @within
#   function test:battle/ui/active_skill_minecart_populate
#   function test:battle/ui/active_skill_minecart_populate_loop
execute unless data storage test: acp.q[0] run return 0
execute if score #acp_i test.temporary >= #acp_from test.temporary if score #acp_i test.temporary < #acp_to test.temporary run function test:battle/ui/active_skill_minecart_populate_slot
data remove storage test: acp.q[0]
scoreboard players add #acp_i test.temporary 1
function test:battle/ui/active_skill_minecart_populate_loop
