#> test:asset/magic/run
# 要素の数値(一覧の cost と params。スプレッドシートの「魔法の数値」タブから生成)を作業用に写し、
# test:asset/magic/<folder>/<id> にマクロ引数として渡して呼ぶ(魔法の組み立てはすべてここを通す)
# @input
#   macro {id, folder}
#       魔法の要素のidと、その関数のフォルダ(type / effect / status)
# @within
#   function test:asset/magic/run
#   function test:battle/action/skill_cast/build_effect_repeat
#   function test:battle/action/skill_cast/build_type
#   function test:magic/crafter/build_effect/dispatch
#   function test:magic/crafter/stage/link

data modify storage test: registry_work.magic_args set value {}
$execute if data storage test: asset.magic.types[{id:"$(id)"}] run data modify storage test: registry_work.magic_args set from storage test: asset.magic.types[{id:"$(id)"}].params
$execute if data storage test: asset.magic.types[{id:"$(id)"}] run data modify storage test: registry_work.magic_args.cost set from storage test: asset.magic.types[{id:"$(id)"}].cost
$execute if data storage test: asset.magic.effects[{id:"$(id)"}] run data modify storage test: registry_work.magic_args set from storage test: asset.magic.effects[{id:"$(id)"}].params
$execute if data storage test: asset.magic.effects[{id:"$(id)"}] run data modify storage test: registry_work.magic_args.cost set from storage test: asset.magic.effects[{id:"$(id)"}].cost

$execute if data storage test: asset.magic.effects[{id:"$(id)"}].conflict run function test:magic/conflict/mark with storage test: asset.magic.effects[{id:"$(id)"}]
# バフを付けるだけの要素は、自分の関数を持たない
$execute if data storage test: asset.magic.effects[{id:"$(id)"}].buff run data modify storage test: registry_work.magic_args.buff set from storage test: asset.magic.effects[{id:"$(id)"}].buff
execute if data storage test: registry_work.magic_args.buff run return run function test:asset/magic/buff with storage test: registry_work.magic_args
$function test:asset/magic/$(folder)/$(id) with storage test: registry_work.magic_args
