#> test:magic/registry/queue_types
# タイプレジストリを registry_work.type_queue へ、末尾から取り出すとレジストリ定義順になる形で積む
# registry_workは呼び出し元が先に書いた値(combo等)を保持したまま使うため、ここで丸ごと初期化しないこと
# (かつて入れていた「複合タグでなければ{}にする」ガードは判定が効かず毎回リセットしてしまい、
#  確定処理で直前に書いた選択状態が消える不具合になった)
# @within
#   function test:battle/**
#   function test:magic/**
#   function test:projectile/**

data modify storage test: registry_work.reverse_src set from storage test: asset.magic.types
data remove storage test: registry_work.reverse_dst
function test:magic/registry/reverse_loop
data modify storage test: registry_work.type_queue set from storage test: registry_work.reverse_dst
