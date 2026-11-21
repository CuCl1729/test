#> test:magic/beam/owner_gone
# 終わる(設置物は残すが、ビームは残さない)
# @context 持ち主が使えない状態になった自動ビーム
# @within
#   function test:magic/beam/auto_tick
#   function test:magic/owner/rejoin
tag @a remove magic_owner
function test:magic/root/kill
