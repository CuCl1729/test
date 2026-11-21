#> test:smith/fuse_name_set
# @macro a: 1本目の名前(最後の空白を除いたもの) / b: 2本目の名前(最後の空白はレベルの前の区切りとして残す)
$data modify storage test: smith.a.components."minecraft:custom_name".text set value "$(a)・$(b)"
