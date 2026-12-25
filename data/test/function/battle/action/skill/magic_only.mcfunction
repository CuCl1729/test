#> test:battle/action/skill/magic_only
# 魔法だけが使える場合の分岐。test:battle/action/skill/category_countが
# 既にtest:magic/registry/queue_types+test:battle/action/skill/known_loopを実行済みなので、その結果(#known_type_count/
# registry_work.only_type)をそのまま使う(=以前のtest:battle/action/skillと全く同じ挙動)
# @context 詠唱者(チャット式)
# @within
#   function test:battle/action/skill
#   function test:battle/action/skill_list/dispatch

execute if score #known_type_count test.temporary matches 1 run return run function test:battle/action/skill/single_type with storage test: registry_work.only_type

function test:battle/ui/skill_type/select
