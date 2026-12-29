#> test:enchant/hit/kill
# このヒットで倒れた相手1体につき1回だけの効果(撃破時の回復と、武器の改造の「撃破時」)
# @context このヒットで倒れた相手
# @within function test:enchant/hit

tag @s add ench_healed
execute if data storage test: buff_from.ench.heal unless data storage test: buff_from.ench{heal:0} run function test:enchant/hit/kill_heal
execute if data storage test: buff_from.ench.fx.kill[0] run function test:enchant/fx/run {path:"buff_from.ench.fx.kill"}
