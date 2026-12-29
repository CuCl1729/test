#> test:aspect/start/old
# 前の版の知識(oh_my_dat の test.research.knowledge)を相に足す
# @context プレイヤー(please 実行済み)
# @input
#   macro {from, to}
#       知識の属性と、足す相
# @within function test:aspect/start

scoreboard players set #asp_old test.temporary 0
$execute store result score #asp_old test.temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.research.knowledge.$(from)
$scoreboard players operation @s test.aspect.$(to) += #asp_old test.temporary
