#> test:gather/look_after
# @context 採取ポイント(interaction)
# @input
#   macro {after}
#       採った後の見た目(空のときは生成スクリプトが air にしてある。ほかのキーも渡ってくるが使わない)
# @within
#   function test:gather/look_after_of
#   function test:gather/refresh

$execute at @s align xyz as @e[type=block_display,tag=gather_display,distance=..0.1] run data modify entity @s block_state set value {id:"$(after)"}
