#> test:status/regene/
# 最大HPが1以上でない(まだ組で持っていない人も)なら初期化する
# @within
#   advancement test:status/regene
#   function test:consumable/heal
execute unless score @s test.status.hp_max.hi matches 1.. unless score @s test.status.hp_max.lo matches 1.. run function test:init/player
# 防御側の初期値が追加される前に作られたプレイヤー向け(未設定のときだけ一度入れる)
execute unless score @s test.def.coefficient matches 1.. run function test:init/asset/status/defense

function test:status/level_up
# レベルが変わったら(何レベル上がっても最後のレベルで1回)共通の成長を組み直す。前からいるプレイヤーもここで入る
execute if score @s test.status.level matches 1.. unless score @s test.level_bonus.level = @s test.status.level run function test:job/refresh_bonus

# ターン制のマップ(test:turn とその戦闘用アリーナ test:arena)にいる間は毎秒の回復を止める
# (回復魔法が意味を持たなくなるため)。代わりにbattle/turn_start_playerで
# 手番が回ってくるたびに1回だけ回復させる。ダウン中も回復しない(蘇生でだけ起き上がるように)
execute unless entity @s[tag=downed] unless dimension test:turn unless dimension test:arena run function test:status/regene/hp
execute unless entity @s[tag=downed] unless dimension test:turn unless dimension test:arena run function test:status/regene/mp

scoreboard players operation @s test.status.burnout -= @s test.status.divergence

execute if score @s test.status.burnout matches ..-1 run scoreboard players set @s test.status.burnout 0

advancement revoke @s only test:status/regene