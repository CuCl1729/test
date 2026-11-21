#> test:buff/migrate_time
# 内部。
# 付け直した段は経過0・次の発動は1周期後から始まるので、古い一覧の経過時間・次の発動時刻・
# まだ鳴っていない一度きりのタイマーを引き継ぐ(どれも経過時間で数えた値で、新しい台帳と同じ数え方)。
# 周期・タイマーは今の定義が持っているときだけ(定義から消えたものを段に足さない)
# @context 受け手(OhMyDat は受け手を指している)
# @input
#   macro {id}
#       移したバフ
# @within function test:buff/migrate_loop
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger[{id:"$(id)"}].units[0] run return 0
$execute if data storage test: buff_work.mig.one.elapsed run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger[{id:"$(id)"}].units[].elapsed set from storage test: buff_work.mig.one.elapsed
$execute if data storage test: asset.buff.types[{id:"$(id)"}].interval if data storage test: buff_work.mig.one.next_interval run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger[{id:"$(id)"}].units[{}].next_interval set from storage test: buff_work.mig.one.next_interval
$execute if data storage test: asset.buff.types[{id:"$(id)"}].timers if data storage test: buff_work.mig.one.timers run data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.buff_state.ledger[{id:"$(id)"}].units[{}].timers set from storage test: buff_work.mig.one.timers
