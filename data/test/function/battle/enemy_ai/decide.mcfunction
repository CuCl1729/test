#> test:battle/enemy_ai/decide
# 攻撃/防御/固有ギミックを重み付き抽選で選び、対応する行動を実行する。
# enemy.data.ai(asset/enemy/<name>/.mcfunctionが宣言する。宣言が無くても攻撃と最低限の防御だけの
# シンプルな敵として動く)を読んで候補と重みを組み立てる
# @context 手番の敵
# @within function test:battle/turn/enemy_delay_resolve

# HPの割合(%)。最大HPが内部で1億以上なら近似(test:status/hp_ratio)。最大HPが0以下なら100
scoreboard players set #hp_ratio test.temporary 100
scoreboard players set #hp_digits test.temporary 2
function test:status/hp_ratio
scoreboard players operation #hp_percent test.buff.work = #hp_ratio test.temporary

# 行動パターン(シートの「行動パターン」)がある敵は抽選せず、決まった順に動く
execute if data entity @s data.ai.pattern[0] run return run function test:battle/enemy_ai/pattern

# 攻撃の重みは固定。防御はHPが減っても増えない固定値(戦闘が長引くのを防ぐため、敵は基本的に
# 防御を選ばない。宣言が無ければ既定値0=一切防御しない。特定の敵にだけ防御行動を持たせたい場合は
# data.ai.defend_weightで明示的に重みを宣言する)
scoreboard players set #attack_weight test.buff.work 60

scoreboard players set #defend_weight test.buff.work 0
execute store result score #defend_weight test.buff.work run data get entity @s data.ai.defend_weight
execute if score #defend_weight test.buff.work matches ..0 run scoreboard players set #defend_weight test.buff.work 0

# 固有ギミック(HP条件・クールダウンを満たすものだけ)を候補に積む
data modify storage test: enemy_ai_work.candidates set value []
data modify storage test: enemy_ai_work.gimmick_queue set value []
execute if data entity @s data.ai.gimmicks[0] run data modify storage test: enemy_ai_work.gimmick_queue set from entity @s data.ai.gimmicks
function test:battle/enemy_ai/roll/gimmick_filter_loop

# 合計重みを求める(攻撃+防御+ギミック)
scoreboard players operation #total_weight test.buff.work = #attack_weight test.buff.work
scoreboard players operation #total_weight test.buff.work += #defend_weight test.buff.work

data modify storage test: enemy_ai_work.weight_sum_queue set from storage test: enemy_ai_work.candidates
function test:battle/enemy_ai/roll/sum_gimmick_weights_loop

execute if score #total_weight test.buff.work matches ..0 run scoreboard players set #total_weight test.buff.work 1

# 1〜合計重みの範囲で抽選し、攻撃→防御→ギミックの順に重みぶんずつ引いていって選ばれた行動を実行する
# (範囲を合計重みに合わせて直接引くので、デバッグメニューで最小=攻撃・最大=最後のギミックに固定できる)
data modify storage test: rng_args set value {key:"enemy_action",min:1}
execute store result storage test: rng_args.max int 1 run scoreboard players get #total_weight test.buff.work
scoreboard players set #roll test.buff.work 0
execute store result score #roll test.buff.work run function test:rng/roll with storage test: rng_args

execute if score #log_battle test.debug.enabled matches 1 run function test:debug/trace/battle/enemy_action

execute if score #roll test.buff.work <= #attack_weight test.buff.work run return run function test:battle/action/attack
scoreboard players operation #roll test.buff.work -= #attack_weight test.buff.work

execute if score #roll test.buff.work <= #defend_weight test.buff.work run return run function test:battle/action/defend
scoreboard players operation #roll test.buff.work -= #defend_weight test.buff.work

data modify storage test: enemy_ai_work.dispatch_queue set from storage test: enemy_ai_work.candidates
function test:battle/enemy_ai/roll/dispatch_gimmick_loop
