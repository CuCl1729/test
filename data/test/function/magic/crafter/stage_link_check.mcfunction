#> test:magic/crafter/stage_link_check
# registry_work.link_after.list = つなぎの前に置ける形態の一覧(レジストリの after)。
# 閉じたばかりの段(stages[-1])の形態がどれでもなければ不正。
# 「一定間隔」のように複数の形態の後ろに置けるつなぎがあるため、after は常に一覧で持つ
# @within function test:magic/crafter/stage_link
scoreboard players set #link_ok test.temporary 0
function test:magic/crafter/stage_link_loop
execute if score #link_ok test.temporary matches 0 run function test:magic/crafter/stage_bad {why:"不正な段とつなぎの組み合わせです",add:0}
