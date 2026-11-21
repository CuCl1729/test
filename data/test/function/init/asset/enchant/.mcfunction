#> test:init/asset/enchant/
# エンチャントのレジストリ(スプレッドシートの「エンチャント」タブから生成)。asset.enchant.<id>・asset.enchant_pool・asset.enchant_total
# @within function test:init/asset/

data modify storage test: asset.enchant set value {}
function test:init/asset/enchant/generated/enchants
