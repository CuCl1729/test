#> test:battle/action/skill_list/add_job
# @macro job / node: 戦闘で使える職業スキル。名前は test:job/skill/load_entry の label
$function test:job/skill/load_entry {job:"$(job)",node:"$(node)"}
$data modify storage test: skill_list.e set value {kind:"job",job:"$(job)",node:"$(node)",label:""}
data modify storage test: skill_list.e.label set from storage test: job_work.skill_entry.label
data modify storage test: skill_list.out append from storage test: skill_list.e
