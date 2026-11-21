#> test:job/skill/bundle_resolve
# (job_work.consume_entryとして展開済み)。埋め込まれたUUIDでオーナーを特定し、その場で実行させる
# @input
#   macro {owner_uuid}
#       取り出された印アイテムのcustom_data.test
# @within
#   function test:job/skill/bundle_check_dropped
#   function test:job/skill/bundle_check_inventory

$execute as @a[nbt={UUID:$(owner_uuid)}] at @s run function test:job/skill/bundle_resolve_as_owner with storage test: job_work.consume_entry
