#> test:magic/root/kill
# 先にルート参照を1つ返し(居なければ何もしない)、そのうえで必ず消える
# @context 消える持続物
# @within
#   function test:magic/beam/auto_tick
#   function test:magic/beam/owner_gone
#   function test:magic/cont/self_end
#   function test:magic/cont/self_tick
#   function test:magic/field/end
#   function test:magic/place/fire
#   function test:magic/place/put
function test:magic/root/release
return run kill @s
