#> test:asset/magic/status/atk_def
# 威力上昇(test:asset/magic/status/atk)と同じ重ね方で、見るステータスだけ防御にする
# @input
#   macro {cost, per_stack, max_stacks}
#       「魔法の数値」タブの値
# @within function test:asset/magic/run
$function test:asset/magic/status/atk {cost:$(cost),per_stack:$(per_stack),max_stacks:$(max_stacks)}
data modify storage test: magic.loot.status.data.magic.atk_id set value "atk_def"
