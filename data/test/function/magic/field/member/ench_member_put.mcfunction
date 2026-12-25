#> test:magic/field/member/ench_member_put
# まだ覚えていなければ {e, buff:[]} を足し、ench を今のエンチャントのバフの一覧にする
# @context 付けた相手(場は tag=field_self)
# @input
#   macro {e}
# @within function test:magic/field/member/ench_member
$execute unless data entity @e[tag=field_self,limit=1] data.members[{e:$(e)}] run data modify entity @e[tag=field_self,limit=1] data.members append value {e:$(e),buff:[]}
$data modify entity @e[tag=field_self,limit=1] data.members[{e:$(e)}].ench set from storage test: buff_from.ench.buff
$execute if entity @s[type=player] run data modify entity @e[tag=field_self,limit=1] data.members[{e:$(e)}].player set value 1b
