#> test:big/migrate/one
# @s が古い得点 $(n) を持ち、$(n).hi がまだ無ければ hi/lo に分けて移す。$(n).hi がもうあれば(移した後に組み直された値)そちらが正しい。
# どちらでも古い得点は消す。得点そのものが無い世界では条件の行ごと失敗するので何もしない
# @input
#   macro {n}
#       古い得点の名前
# @within
#   function test:big/migrate/
#   function test:big/migrate/stat

$execute if score @s $(n) = @s $(n) unless score @s $(n).hi = @s $(n).hi run function test:big/migrate/split {n:"$(n)"}
$scoreboard players reset @s $(n)
