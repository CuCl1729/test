#> test:big/text_int
# text と同じだが、小数部を出さない(「1,234,567」。0の側へ切り捨て)
# @within
#   function test:damage/pop_text
#   function test:damage/total
#   function test:ui/hud/render_gauge
scoreboard players set #big_frac_on test.temporary 0
function test:big/text_body
