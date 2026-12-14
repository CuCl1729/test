#> test:debug/inspect/element
# @context 表示する対象
# @input
#   macro {type, label}
#       属性名(fire等)と表示名
# @within function test:debug/inspect/show

# ダメージは大きな数なので、見せる文字(100で割った値)にしてから出す
$scoreboard players operation #a test.big.hi = @s test.$(type)_damage.hi
$scoreboard players operation #a test.big.lo = @s test.$(type)_damage.lo
function test:big/text
$tellraw @a[tag=debug_viewer] [{text:"  $(label): ",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:white},{text:" / ",color:gray},{score:{name:"@s",objective:"test.$(type)_resist"},color:white},{text:" / ",color:gray},{score:{name:"@s",objective:"test.$(type)_resist.pene"},color:white},{text:" / ",color:gray},{score:{name:"@s",objective:"test.$(type)_resist.debuff"},color:white},{text:" / ",color:gray},{score:{name:"@s",objective:"test.$(type)_damage_inc.bonus"},color:white}]
