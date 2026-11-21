#> test:job/skill/bundle_resolve_as_owner
# 職業スキルを発動してから、バンドルを満杯へ戻す(位置・並びを保ったまま補充するだけで、
# skill_order自体はここでは一切変更しない)
# @context 特定できたオーナー
# @input
#   macro {job, node}
#       取り出された印アイテムのcustom_data.test
# @within function test:job/skill/bundle_resolve

function #oh_my_dat:please

$function test:job/skill/use {job:"$(job)",node:"$(node)"}

function test:job/bundle/rebuild
