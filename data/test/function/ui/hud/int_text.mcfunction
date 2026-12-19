#> test:ui/hud/int_text
# 整数 v を文字にして hud_work.s に入れる
# @input
#   macro {v}
#       整数
# @within function test:ui/hud/render_number
$data modify storage test: hud_work.s set value "$(v)"
