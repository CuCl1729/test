#> test:smith/modify/el_max
# smith.cd.damage.<el> の各項目を、項目ごとの最大(#sm_atk・#sm_hp・#sm_def・#sm_base。無ければ −1)に入れる
# @input
#   macro {el}
#       属性
# @within function test:smith/modify/element
$execute if data storage test: smith.cd.damage.$(el).atk store result score #sm_v test.temporary run data get storage test: smith.cd.damage.$(el).atk
$execute if data storage test: smith.cd.damage.$(el).atk if score #sm_v test.temporary > #sm_atk test.temporary run scoreboard players operation #sm_atk test.temporary = #sm_v test.temporary
$execute if data storage test: smith.cd.damage.$(el).hp_max store result score #sm_v test.temporary run data get storage test: smith.cd.damage.$(el).hp_max
$execute if data storage test: smith.cd.damage.$(el).hp_max if score #sm_v test.temporary > #sm_hp test.temporary run scoreboard players operation #sm_hp test.temporary = #sm_v test.temporary
$execute if data storage test: smith.cd.damage.$(el).def store result score #sm_v test.temporary run data get storage test: smith.cd.damage.$(el).def
$execute if data storage test: smith.cd.damage.$(el).def if score #sm_v test.temporary > #sm_def test.temporary run scoreboard players operation #sm_def test.temporary = #sm_v test.temporary
$execute if data storage test: smith.cd.damage.$(el).base store result score #sm_v test.temporary run data get storage test: smith.cd.damage.$(el).base
$execute if data storage test: smith.cd.damage.$(el).base if score #sm_v test.temporary > #sm_base test.temporary run scoreboard players operation #sm_base test.temporary = #sm_v test.temporary
