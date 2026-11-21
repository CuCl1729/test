#> test:magic/crafter/stage_link_one
# 比べる相手は前の段の形態 registry_work.link_form(test:magic/crafter/stage_link が決める)
# @input
#   macro {one}
#       つなぎの前に置ける形態のひとつ(ほかのキーも渡ってくるが使わない)
# @within function test:magic/crafter/stage_link_loop
$execute if data storage test: registry_work{link_form:"$(one)"} run scoreboard players set #link_ok test.temporary 1
