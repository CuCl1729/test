#> test:job/reset/run
# 戦闘中・未解放なら何もしない。その職業の取得内容を空にし、未使用ポイントを「職業レベル−1」
# (レベル1で0、レベルアップごとに1なので獲得の総量)にする。今のコストの合計から返さないので、シートでコストが
# 変わってもポイントは増えない。レベル・経験値・解放状態・ほかの職業はそのまま
# @context リセットするプレイヤー(please実行済み)
# @input
#   macro {job}
#       職業id
# @within function test:job/ui/reset_do

execute if score @s test.battle.id matches 1.. run return fail
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(job) run return fail

$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills set value {}
$execute store result score #reset_point test.temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).level
scoreboard players remove #reset_point test.temporary 1
execute if score #reset_point test.temporary matches ..-1 run scoreboard players set #reset_point test.temporary 0
$execute store result storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skill_point int 1 run scoreboard players get #reset_point test.temporary
$data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.skill_order[{job:"$(job)"}]

function test:job/refresh_bonus
function test:job/bundle/rebuild
function test:job/advancement/sync
return 1
