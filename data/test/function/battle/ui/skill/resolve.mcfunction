#> test:battle/ui/skill/resolve
# @context タイプ選択(トグル/決定)を行ったプレイヤー(チャット式)
# @within function test:battle/ui/skill/poll

scoreboard players operation #skill_select test.battle.skill_select = @s test.battle.skill_select
scoreboard players set @s test.battle.skill_select 0

# 99は決定ボタン
execute if score #skill_select test.battle.skill_select matches 99 run return run function test:battle/ui/skill_type/confirm

# それ以外はレジストリの並び順の番号なので、対応するタイプの選択状態をトグルする
scoreboard players set #type_index test.temporary 1
function test:magic/registry/queue_types
function test:battle/ui/skill_type/toggle_loop

scoreboard players enable @s test.battle.skill_select
function test:battle/ui/skill_type/display
