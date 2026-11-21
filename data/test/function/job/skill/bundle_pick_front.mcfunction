#> test:job/skill/bundle_pick_front
# バンドルの中身はskill_orderを反転して書くため、skill_orderの末尾へ移すとバンドルの先頭
# (手に持って右クリックしたときに次に出てくる位置)になる
# @context 対象プレイヤー(please実行済み)
# @input
#   macro {job, node}
#       インベントリ画面で取り出されたスキル
# @within function test:job/skill/bundle_check_cursor

$data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.skill_order[{job:"$(job)",node:"$(node)"}]
$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.skill_order append value {job:"$(job)",node:"$(node)"}

function test:job/bundle/rebuild
