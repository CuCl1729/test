#> test:magic/crafter/link_form
# 段の形態 link_form.form を、つなぎの after と比べる形にする。継続と組んだ段は動きが別物なので、
# 投射 → beam、範囲 → field、自己 → self_sustain として見る
# @input
#   storage test: link_form {form, flags}
#       form は段の magic_type、flags は段の要素の印({continuous:1b} など)
# @within
#   function test:magic/crafter/stage/link
#   function test:magic/table/line/list

execute if data storage test: link_form.flags{continuous:1b} if data storage test: link_form{form:"projectile"} run data modify storage test: link_form.form set value "beam"
execute if data storage test: link_form.flags{continuous:1b} if data storage test: link_form{form:"aoe"} run data modify storage test: link_form.form set value "field"
execute if data storage test: link_form.flags{continuous:1b} if data storage test: link_form{form:"self"} run data modify storage test: link_form.form set value "self_sustain"
