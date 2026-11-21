#> test:item/weapon/lore/num
# storage test: lore_work.n の数値を、水色の数字として行(lore_work.line)に足す
# @within
#   function test:consumable/**
#   function test:item/**

function test:item/weapon/lore/num_colored {color:"aqua"}
