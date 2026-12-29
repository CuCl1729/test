#> test:init/asset/recipe/generated/recipes
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# カスタムクラフターのレシピ(スプレッドシートの「レシピ」タブ)。asset.recipe.<id> = {id, name, shape_text, mat_text, out:{kind,id,count}, pred, locked?, inputs}、
# asset.recipe_index."<9マスのキー>" = {recipe, need:[9マスの必要数]}(形を3×3の置ける位置すべてに置いたもの)。作るのは test:craft/custom/
# @within function test:init/**

data modify storage test: asset.recipe.factory_key set value {id:"factory_key",name:"工場の鍵",shape_text:".a./.a./.b.",mat_text:"a=material:copper_ingot; b=material:iron_ingot",out:{kind:"factory_key",id:"factory_key",count:1},pred:"*[minecraft:custom_data~{test:{factory_key:1b}}]",inputs:[{kind:"material",id:"copper_ingot",count:2},{kind:"material",id:"iron_ingot",count:1}]}
data modify storage test: asset.recipe_ids append value "factory_key"
data modify storage test: asset.recipe.scanner set value {id:"scanner",name:"観測鏡",shape_text:".a./aba/.a.",mat_text:"a=material:copper_ingot; b=material:mana_shard",out:{kind:"scanner",id:"scanner",count:1},pred:"*[minecraft:custom_data~{test:{scanner:1b}}]",inputs:[{kind:"material",id:"copper_ingot",count:4},{kind:"material",id:"mana_shard",count:1}]}
data modify storage test: asset.recipe_ids append value "scanner"
data modify storage test: asset.recipe.casing_copper set value {id:"casing_copper",name:"銅の筐体",shape_text:"aaa/a.a/aaa",mat_text:"a=material:copper_ingot*2",out:{kind:"machine_part",id:"casing_copper",count:4},pred:"*[minecraft:custom_data~{test:{machine_item:\"casing_copper\"}}]",inputs:[{kind:"material",id:"copper_ingot",count:16}]}
data modify storage test: asset.recipe_ids append value "casing_copper"
data modify storage test: asset.recipe.casing_iron set value {id:"casing_iron",name:"鉄の筐体",shape_text:"aaa/a.a/aaa",mat_text:"a=material:iron_ingot*2",out:{kind:"machine_part",id:"casing_iron",count:4},pred:"*[minecraft:custom_data~{test:{machine_item:\"casing_iron\"}}]",inputs:[{kind:"material",id:"iron_ingot",count:16}],locked:1b}
data modify storage test: asset.recipe_ids append value "casing_iron"
data modify storage test: asset.recipe.port_in set value {id:"port_in",name:"搬入口",shape_text:"aaa/a.a/a.a",mat_text:"a=material:copper_ingot",out:{kind:"machine_part",id:"port_in",count:1},pred:"*[minecraft:custom_data~{test:{machine_item:\"port_in\"}}]",inputs:[{kind:"material",id:"copper_ingot",count:7}]}
data modify storage test: asset.recipe_ids append value "port_in"
data modify storage test: asset.recipe.port_out set value {id:"port_out",name:"搬出口",shape_text:"a.a/a.a/aaa",mat_text:"a=material:copper_ingot",out:{kind:"machine_part",id:"port_out",count:1},pred:"*[minecraft:custom_data~{test:{machine_item:\"port_out\"}}]",inputs:[{kind:"material",id:"copper_ingot",count:7}]}
data modify storage test: asset.recipe_ids append value "port_out"
data modify storage test: asset.recipe.wrench set value {id:"wrench",name:"レンチ",shape_text:"a.a/.a./.b.",mat_text:"a=material:iron_ingot; b=vanilla:stick",out:{kind:"wrench",id:"wrench",count:1},pred:"*[minecraft:custom_data~{test:{machine_item:\"wrench\"}}]",inputs:[{kind:"material",id:"iron_ingot",count:3},{kind:"vanilla",id:"stick",count:1}]}
data modify storage test: asset.recipe_ids append value "wrench"
data modify storage test: asset.recipe.crusher_egg set value {id:"crusher_egg",name:"粉砕機",shape_text:"aba/bcb/aba",mat_text:"a=material:iron_ingot; b=material:stone_dust; c=material:steel",out:{kind:"machine_egg",id:"crusher",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"machine:crusher\"}}]",inputs:[{kind:"material",id:"iron_ingot",count:4},{kind:"material",id:"stone_dust",count:4},{kind:"material",id:"steel",count:1}],locked:1b}
data modify storage test: asset.recipe_ids append value "crusher_egg"
data modify storage test: asset.recipe.smelter_egg set value {id:"smelter_egg",name:"精錬炉",shape_text:"aba/bcb/aba",mat_text:"a=material:iron_ingot; b=material:stone_dust; c=material:pure_copper",out:{kind:"machine_egg",id:"smelter",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"machine:smelter\"}}]",inputs:[{kind:"material",id:"iron_ingot",count:4},{kind:"material",id:"stone_dust",count:4},{kind:"material",id:"pure_copper",count:1}],locked:1b}
data modify storage test: asset.recipe_ids append value "smelter_egg"
data modify storage test: asset.recipe.novice_pickaxe set value {id:"novice_pickaxe",name:"見習いのツルハシ",shape_text:"aaa/.b./.b.",mat_text:"a=material:copper_ingot; b=vanilla:stick",out:{kind:"pickaxe",id:"novice_pickaxe",count:1},pred:"*[minecraft:custom_data~{test:{pickaxe:{id:\"novice_pickaxe\"}}}]",inputs:[{kind:"material",id:"copper_ingot",count:3},{kind:"vanilla",id:"stick",count:2}]}
data modify storage test: asset.recipe_ids append value "novice_pickaxe"
data modify storage test: asset.recipe.miner_pickaxe set value {id:"miner_pickaxe",name:"鉱夫のツルハシ",shape_text:"aaa/.b./.b.",mat_text:"a=material:pure_copper; b=vanilla:stick",out:{kind:"pickaxe",id:"miner_pickaxe",count:1},pred:"*[minecraft:custom_data~{test:{pickaxe:{id:\"miner_pickaxe\"}}}]",inputs:[{kind:"material",id:"pure_copper",count:3},{kind:"vanilla",id:"stick",count:2}]}
data modify storage test: asset.recipe_ids append value "miner_pickaxe"
data modify storage test: asset.recipe.copper_sickle set value {id:"copper_sickle",name:"銅の鎌",shape_text:".aa/.b./b..",mat_text:"a=material:copper_ingot; b=vanilla:stick",out:{kind:"gather_tool",id:"copper_sickle",count:1},pred:"*[minecraft:custom_data~{test:{gather_tool:{id:\"copper_sickle\"}}}]",inputs:[{kind:"material",id:"copper_ingot",count:2},{kind:"vanilla",id:"stick",count:2}]}
data modify storage test: asset.recipe_ids append value "copper_sickle"
data modify storage test: asset.recipe.iron_sickle set value {id:"iron_sickle",name:"鉄の鎌",shape_text:".aa/.b./b..",mat_text:"a=material:iron_ingot; b=vanilla:stick",out:{kind:"gather_tool",id:"iron_sickle",count:1},pred:"*[minecraft:custom_data~{test:{gather_tool:{id:\"iron_sickle\"}}}]",inputs:[{kind:"material",id:"iron_ingot",count:2},{kind:"vanilla",id:"stick",count:2}]}
data modify storage test: asset.recipe_ids append value "iron_sickle"
data modify storage test: asset.recipe.earth_seed set value {id:"earth_seed",name:"土の作物の種",shape_text:".a./aba/.a.",mat_text:"a=material:herb_leaf; b=material:earth_essence",out:{kind:"magic_seed",id:"earth_crop",count:2},pred:"*[minecraft:custom_data~{test:{magic_seed:\"earth_crop\"}}]",inputs:[{kind:"material",id:"herb_leaf",count:4},{kind:"material",id:"earth_essence",count:1}]}
data modify storage test: asset.recipe_ids append value "earth_seed"
data modify storage test: asset.recipe.water_seed set value {id:"water_seed",name:"水の作物の種",shape_text:".a./aba/.a.",mat_text:"a=material:herb_leaf; b=material:water_essence",out:{kind:"magic_seed",id:"water_crop",count:2},pred:"*[minecraft:custom_data~{test:{magic_seed:\"water_crop\"}}]",inputs:[{kind:"material",id:"herb_leaf",count:4},{kind:"material",id:"water_essence",count:1}]}
data modify storage test: asset.recipe_ids append value "water_seed"
data modify storage test: asset.recipe.wheat_seeds set value {id:"wheat_seeds",name:"小麦の種",shape_text:"a../.../...",mat_text:"a=material:herb_leaf",out:{kind:"vanilla",id:"wheat_seeds",count:2},pred:"minecraft:wheat_seeds",inputs:[{kind:"material",id:"herb_leaf",count:1}]}
data modify storage test: asset.recipe_ids append value "wheat_seeds"
data modify storage test: asset.recipe.carrot set value {id:"carrot",name:"ニンジン",shape_text:"a../.../...",mat_text:"a=material:medicinal_root",out:{kind:"vanilla",id:"carrot",count:1},pred:"minecraft:carrot",inputs:[{kind:"material",id:"medicinal_root",count:1}]}
data modify storage test: asset.recipe_ids append value "carrot"
data modify storage test: asset.recipe.potato set value {id:"potato",name:"ジャガイモ",shape_text:"ab./.../...",mat_text:"a=material:medicinal_root; b=material:herb_leaf",out:{kind:"vanilla",id:"potato",count:1},pred:"minecraft:potato",inputs:[{kind:"material",id:"medicinal_root",count:1},{kind:"material",id:"herb_leaf",count:1}]}
data modify storage test: asset.recipe_ids append value "potato"
data modify storage test: asset.recipe.beetroot_seeds set value {id:"beetroot_seeds",name:"ビートルートの種",shape_text:"a../.../...",mat_text:"a=material:flower_petal",out:{kind:"vanilla",id:"beetroot_seeds",count:2},pred:"minecraft:beetroot_seeds",inputs:[{kind:"material",id:"flower_petal",count:1}]}
data modify storage test: asset.recipe_ids append value "beetroot_seeds"
data modify storage test: asset.recipe.power_rune set value {id:"power_rune",name:"力のルーン",shape_text:".a./aba/.a.",mat_text:"a=material:mana_shard; b=material:bone",out:{kind:"rune",id:"power_rune",count:1},pred:"*[minecraft:custom_data~{test:{rune:\"power_rune\"}}]",inputs:[{kind:"material",id:"mana_shard",count:4},{kind:"material",id:"bone",count:1}]}
data modify storage test: asset.recipe_ids append value "power_rune"
data modify storage test: asset.recipe.guard_rune set value {id:"guard_rune",name:"守りのルーン",shape_text:".a./aba/.a.",mat_text:"a=material:mana_shard; b=material:goblin_hide",out:{kind:"rune",id:"guard_rune",count:1},pred:"*[minecraft:custom_data~{test:{rune:\"guard_rune\"}}]",inputs:[{kind:"material",id:"mana_shard",count:4},{kind:"material",id:"goblin_hide",count:1}]}
data modify storage test: asset.recipe_ids append value "guard_rune"
data modify storage test: asset.recipe.vigor_rune set value {id:"vigor_rune",name:"活力のルーン",shape_text:".a./aba/.a.",mat_text:"a=material:mana_shard; b=material:medicinal_root",out:{kind:"rune",id:"vigor_rune",count:1},pred:"*[minecraft:custom_data~{test:{rune:\"vigor_rune\"}}]",inputs:[{kind:"material",id:"mana_shard",count:4},{kind:"material",id:"medicinal_root",count:1}]}
data modify storage test: asset.recipe_ids append value "vigor_rune"
data modify storage test: asset.recipe.mana_rune set value {id:"mana_rune",name:"知識のルーン",shape_text:".a./aaa/.a.",mat_text:"a=material:mana_shard",out:{kind:"rune",id:"mana_rune",count:1},pred:"*[minecraft:custom_data~{test:{rune:\"mana_rune\"}}]",inputs:[{kind:"material",id:"mana_shard",count:5}]}
data modify storage test: asset.recipe_ids append value "mana_rune"
data modify storage test: asset.recipe.healing_potion set value {id:"healing_potion",name:"回復薬",shape_text:"a../b../...",mat_text:"a=material:herb_leaf; b=material:small_fish",out:{kind:"consumable",id:"healing_potion",count:1},pred:"*[minecraft:custom_data~{test:{consumable:\"healing_potion\"}}]",inputs:[{kind:"material",id:"herb_leaf",count:1},{kind:"material",id:"small_fish",count:1}]}
data modify storage test: asset.recipe_ids append value "healing_potion"
data modify storage test: asset.recipe.mana_dust set value {id:"mana_dust",name:"魔力の粉",shape_text:"ab./.../...",mat_text:"a=material:mana_shard; b=material:stone_dust",out:{kind:"consumable",id:"mana_dust",count:2},pred:"*[minecraft:custom_data~{test:{consumable:\"mana_dust\"}}]",inputs:[{kind:"material",id:"mana_shard",count:1},{kind:"material",id:"stone_dust",count:1}]}
data modify storage test: asset.recipe_ids append value "mana_dust"
data modify storage test: asset.recipe.power_dust set value {id:"power_dust",name:"力の粉",shape_text:"ab./.../...",mat_text:"a=material:bone; b=material:stone_dust",out:{kind:"consumable",id:"power_dust",count:2},pred:"*[minecraft:custom_data~{test:{consumable:\"power_dust\"}}]",inputs:[{kind:"material",id:"bone",count:1},{kind:"material",id:"stone_dust",count:1}]}
data modify storage test: asset.recipe_ids append value "power_dust"
data modify storage test: asset.recipe.revive_feather set value {id:"revive_feather",name:"蘇生の羽",shape_text:".a./aba/.a.",mat_text:"a=material:flower_petal; b=material:big_fish",out:{kind:"consumable",id:"revive_feather",count:1},pred:"*[minecraft:custom_data~{test:{consumable:\"revive_feather\"}}]",inputs:[{kind:"material",id:"flower_petal",count:4},{kind:"material",id:"big_fish",count:1}]}
data modify storage test: asset.recipe_ids append value "revive_feather"
data modify storage test: asset.recipe.earth_essence_iron set value {id:"earth_essence_iron",name:"土のエッセンスから鉄",shape_text:"aaa/a.a/aaa",mat_text:"a=material:earth_essence",out:{kind:"material",id:"iron_ingot",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"iron_ingot\"}}}]",inputs:[{kind:"material",id:"earth_essence",count:8}]}
data modify storage test: asset.recipe_ids append value "earth_essence_iron"
data modify storage test: asset.recipe.water_essence_mana set value {id:"water_essence_mana",name:"水のエッセンスから魔力",shape_text:"aaa/a.a/aaa",mat_text:"a=material:water_essence",out:{kind:"material",id:"mana_shard",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"mana_shard\"}}}]",inputs:[{kind:"material",id:"water_essence",count:8}]}
data modify storage test: asset.recipe_ids append value "water_essence_mana"
data modify storage test: asset.recipe.crafter_egg set value {id:"crafter_egg",name:"カスタムクラフター",shape_text:"aaa/aba/aaa",mat_text:"a=material:twig; b=material:copper_ingot",out:{kind:"station_egg",id:"crafter",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"station:crafter\"}}]",inputs:[{kind:"material",id:"twig",count:8},{kind:"material",id:"copper_ingot",count:1}]}
data modify storage test: asset.recipe_ids append value "crafter_egg"
data modify storage test: asset.recipe.copper_ingot_simple set value {id:"copper_ingot_simple",name:"銅のインゴット",shape_text:"a../.../...",mat_text:"a=ore:copper*3",out:{kind:"material",id:"copper_ingot",count:2},pred:"*[minecraft:custom_data~{test:{material:{kind:\"copper_ingot\"}}}]",inputs:[{kind:"ore",id:"copper",count:3}]}
data modify storage test: asset.recipe_ids append value "copper_ingot_simple"
data modify storage test: asset.recipe.iron_ingot_simple set value {id:"iron_ingot_simple",name:"鉄のインゴット",shape_text:"a../.../...",mat_text:"a=ore:iron*3",out:{kind:"material",id:"iron_ingot",count:2},pred:"*[minecraft:custom_data~{test:{material:{kind:\"iron_ingot\"}}}]",inputs:[{kind:"ore",id:"iron",count:3}]}
data modify storage test: asset.recipe_ids append value "iron_ingot_simple"
data modify storage test: asset.recipe.pure_copper_simple set value {id:"pure_copper_simple",name:"純銅",shape_text:"a../.../...",mat_text:"a=material:copper_ingot*3",out:{kind:"material",id:"pure_copper",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"pure_copper\"}}}]",inputs:[{kind:"material",id:"copper_ingot",count:3}]}
data modify storage test: asset.recipe_ids append value "pure_copper_simple"
data modify storage test: asset.recipe.steel_simple set value {id:"steel_simple",name:"鋼",shape_text:"aba/.../...",mat_text:"a=material:iron_ingot*3; b=vanilla:coal",out:{kind:"material",id:"steel",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"steel\"}}}]",inputs:[{kind:"material",id:"iron_ingot",count:6},{kind:"vanilla",id:"coal",count:1}]}
data modify storage test: asset.recipe_ids append value "steel_simple"
data modify storage test: asset.recipe.steel_bone_simple set value {id:"steel_bone_simple",name:"鋼(骨炭)",shape_text:"aba/.../...",mat_text:"a=material:iron_ingot*3; b=material:bone_char",out:{kind:"material",id:"steel",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"steel\"}}}]",inputs:[{kind:"material",id:"iron_ingot",count:6},{kind:"material",id:"bone_char",count:1}]}
data modify storage test: asset.recipe_ids append value "steel_bone_simple"
data modify storage test: asset.recipe.bone_char_simple set value {id:"bone_char_simple",name:"骨炭",shape_text:"a../.../...",mat_text:"a=material:bone*6",out:{kind:"material",id:"bone_char",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"bone_char\"}}}]",inputs:[{kind:"material",id:"bone",count:6}]}
data modify storage test: asset.recipe_ids append value "bone_char_simple"
data modify storage test: asset.recipe.leather_simple set value {id:"leather_simple",name:"なめし革",shape_text:"aba/.../...",mat_text:"a=material:goblin_hide*2; b=material:twig*4",out:{kind:"material",id:"leather",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"leather\"}}}]",inputs:[{kind:"material",id:"goblin_hide",count:4},{kind:"material",id:"twig",count:4}]}
data modify storage test: asset.recipe_ids append value "leather_simple"
data modify storage test: asset.recipe.mana_crystal_simple set value {id:"mana_crystal_simple",name:"魔力の結晶",shape_text:"a../.../...",mat_text:"a=material:mana_shard*6",out:{kind:"material",id:"mana_crystal",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"mana_crystal\"}}}]",inputs:[{kind:"material",id:"mana_shard",count:6}]}
data modify storage test: asset.recipe_ids append value "mana_crystal_simple"
data modify storage test: asset.recipe.strong_poison_simple set value {id:"strong_poison_simple",name:"濃い毒",shape_text:"a../.../...",mat_text:"a=material:serpent_gland*3",out:{kind:"material",id:"strong_poison",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"strong_poison\"}}}]",inputs:[{kind:"material",id:"serpent_gland",count:3}]}
data modify storage test: asset.recipe_ids append value "strong_poison_simple"
data modify storage test: asset.recipe.serpent_steel_simple set value {id:"serpent_steel_simple",name:"大蛇鋼",shape_text:".a./bcb/.a.",mat_text:"a=material:steel*3; b=material:serpent_scale*3; c=material:serpent_gland*3",out:{kind:"material",id:"serpent_steel",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"serpent_steel\"}}}]",inputs:[{kind:"material",id:"steel",count:6},{kind:"material",id:"serpent_scale",count:6},{kind:"material",id:"serpent_gland",count:3}]}
data modify storage test: asset.recipe_ids append value "serpent_steel_simple"
data modify storage test: asset.recipe.aoe_core set value {id:"aoe_core",name:"範囲攻撃の核",shape_text:".a./aba/.a.",mat_text:"a=material:mana_crystal; b=material:steel",out:{kind:"material",id:"aoe_core",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"aoe_core\"}}}]",inputs:[{kind:"material",id:"mana_crystal",count:4},{kind:"material",id:"steel",count:1}]}
data modify storage test: asset.recipe_ids append value "aoe_core"
data modify storage test: asset.recipe.cell_empty set value {id:"cell_empty",name:"空のセル",shape_text:".a./a.a/.a.",mat_text:"a=material:copper_ingot",out:{kind:"material",id:"cell_empty",count:4},pred:"*[minecraft:custom_data~{test:{material:{kind:\"cell_empty\"}}}]",inputs:[{kind:"material",id:"copper_ingot",count:4}]}
data modify storage test: asset.recipe_ids append value "cell_empty"
data modify storage test: asset.recipe.water_bucket set value {id:"water_bucket",name:"水入りバケツ",shape_text:"a.a/.a./...",mat_text:"a=material:iron_ingot",out:{kind:"vanilla",id:"water_bucket",count:1},pred:"minecraft:water_bucket",inputs:[{kind:"material",id:"iron_ingot",count:3}]}
data modify storage test: asset.recipe_ids append value "water_bucket"
data modify storage test: asset.recipe.vanilla_stick set value {id:"vanilla_stick",name:"棒",shape_text:"a../a../...",mat_text:"a=material:twig",out:{kind:"vanilla",id:"stick",count:2},pred:"minecraft:stick",inputs:[{kind:"material",id:"twig",count:2}]}
data modify storage test: asset.recipe_ids append value "vanilla_stick"
data modify storage test: asset.recipe.stick set value {id:"stick",name:"木の棒",shape_text:"aa./.../...",mat_text:"a=material:twig*2",out:{kind:"material",id:"stick",count:1},pred:"*[minecraft:custom_data~{test:{material:{kind:\"stick\"}}}]",inputs:[{kind:"material",id:"twig",count:4}]}
data modify storage test: asset.recipe_ids append value "stick"
data modify storage test: asset.recipe.washer_egg set value {id:"washer_egg",name:"洗浄槽",shape_text:"aba/bcb/aba",mat_text:"a=material:iron_ingot; b=material:copper_ingot; c=material:cell_empty",out:{kind:"machine_egg",id:"washer",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"machine:washer\"}}]",inputs:[{kind:"material",id:"iron_ingot",count:4},{kind:"material",id:"copper_ingot",count:4},{kind:"material",id:"cell_empty",count:1}],locked:1b}
data modify storage test: asset.recipe_ids append value "washer_egg"
data modify storage test: asset.recipe.centrifuge_egg set value {id:"centrifuge_egg",name:"遠心分離機",shape_text:"aba/bcb/aba",mat_text:"a=material:iron_ingot; b=material:copper_ingot; c=material:steel",out:{kind:"machine_egg",id:"centrifuge",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"machine:centrifuge\"}}]",inputs:[{kind:"material",id:"iron_ingot",count:4},{kind:"material",id:"copper_ingot",count:4},{kind:"material",id:"steel",count:1}],locked:1b}
data modify storage test: asset.recipe_ids append value "centrifuge_egg"
data modify storage test: asset.recipe.extractor_egg set value {id:"extractor_egg",name:"抽出機",shape_text:"aba/bcb/aba",mat_text:"a=material:iron_ingot; b=material:twig; c=material:cell_empty",out:{kind:"machine_egg",id:"extractor",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"machine:extractor\"}}]",inputs:[{kind:"material",id:"iron_ingot",count:4},{kind:"material",id:"twig",count:4},{kind:"material",id:"cell_empty",count:1}],locked:1b}
data modify storage test: asset.recipe_ids append value "extractor_egg"
data modify storage test: asset.recipe.still_egg set value {id:"still_egg",name:"蒸留塔",shape_text:"aba/bcb/aba",mat_text:"a=material:copper_ingot; b=material:cell_empty; c=material:pure_copper",out:{kind:"machine_egg",id:"still",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"machine:still\"}}]",inputs:[{kind:"material",id:"copper_ingot",count:4},{kind:"material",id:"cell_empty",count:4},{kind:"material",id:"pure_copper",count:1}],locked:1b}
data modify storage test: asset.recipe_ids append value "still_egg"
data modify storage test: asset.recipe.alloy_egg set value {id:"alloy_egg",name:"合金炉",shape_text:"aba/bcb/aba",mat_text:"a=material:iron_ingot; b=material:slag; c=material:steel",out:{kind:"machine_egg",id:"alloy",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"machine:alloy\"}}]",inputs:[{kind:"material",id:"iron_ingot",count:4},{kind:"material",id:"slag",count:4},{kind:"material",id:"steel",count:1}],locked:1b}
data modify storage test: asset.recipe_ids append value "alloy_egg"
data modify storage test: asset.recipe.cooler_egg set value {id:"cooler_egg",name:"冷却槽",shape_text:"aba/bcb/aba",mat_text:"a=material:iron_ingot; b=material:cell_empty; c=material:pure_copper",out:{kind:"machine_egg",id:"cooler",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"machine:cooler\"}}]",inputs:[{kind:"material",id:"iron_ingot",count:4},{kind:"material",id:"cell_empty",count:4},{kind:"material",id:"pure_copper",count:1}],locked:1b}
data modify storage test: asset.recipe_ids append value "cooler_egg"
data modify storage test: asset.recipe.earth_seed_first set value {id:"earth_seed_first",name:"土の作物の種(石の粉)",shape_text:".a./aba/.a.",mat_text:"a=material:herb_leaf; b=material:stone_dust*8",out:{kind:"magic_seed",id:"earth_crop",count:1},pred:"*[minecraft:custom_data~{test:{magic_seed:\"earth_crop\"}}]",inputs:[{kind:"material",id:"herb_leaf",count:4},{kind:"material",id:"stone_dust",count:8}]}
data modify storage test: asset.recipe_ids append value "earth_seed_first"
data modify storage test: asset.recipe.water_seed_first set value {id:"water_seed_first",name:"水の作物の種(小魚)",shape_text:".a./aba/.a.",mat_text:"a=material:herb_leaf; b=material:small_fish*4",out:{kind:"magic_seed",id:"water_crop",count:1},pred:"*[minecraft:custom_data~{test:{magic_seed:\"water_crop\"}}]",inputs:[{kind:"material",id:"herb_leaf",count:4},{kind:"material",id:"small_fish",count:4}]}
data modify storage test: asset.recipe_ids append value "water_seed_first"
data modify storage test: asset.recipe.cell_water set value {id:"cell_water",name:"水のセル",shape_text:"ab./.../...",mat_text:"a=material:cell_empty*8; b=vanilla:water_bucket",out:{kind:"material",id:"cell_water",count:8},pred:"*[minecraft:custom_data~{test:{material:{kind:\"cell_water\"}}}]",inputs:[{kind:"material",id:"cell_empty",count:8},{kind:"vanilla",id:"water_bucket",count:1}]}
data modify storage test: asset.recipe_ids append value "cell_water"
data modify storage test: asset.recipe.disassembler_egg set value {id:"disassembler_egg",name:"分解台",shape_text:"aaa/aba/aaa",mat_text:"a=material:twig; b=material:mana_shard",out:{kind:"station_egg",id:"disassembler",count:1},pred:"*[minecraft:custom_data~{test:{egg:\"station:disassembler\"}}]",inputs:[{kind:"material",id:"twig",count:8},{kind:"material",id:"mana_shard",count:1}]}
data modify storage test: asset.recipe_ids append value "disassembler_egg"
data modify storage test: asset.recipe_index."m:copper_ingot,,,m:copper_ingot,,,m:iron_ingot,," set value {recipe:"factory_key",need:[1,0,0,1,0,0,1,0,0]}
data modify storage test: asset.recipe_index.",m:copper_ingot,,,m:copper_ingot,,,m:iron_ingot," set value {recipe:"factory_key",need:[0,1,0,0,1,0,0,1,0]}
data modify storage test: asset.recipe_index.",,m:copper_ingot,,,m:copper_ingot,,,m:iron_ingot" set value {recipe:"factory_key",need:[0,0,1,0,0,1,0,0,1]}
data modify storage test: asset.recipe_index.",m:copper_ingot,,m:copper_ingot,m:mana_shard,m:copper_ingot,,m:copper_ingot," set value {recipe:"scanner",need:[0,1,0,1,1,1,0,1,0]}
data modify storage test: asset.recipe_index."m:copper_ingot,m:copper_ingot,m:copper_ingot,m:copper_ingot,,m:copper_ingot,m:copper_ingot,m:copper_ingot,m:copper_ingot" set value {recipe:"casing_copper",need:[2,2,2,2,0,2,2,2,2]}
data modify storage test: asset.recipe_index."m:iron_ingot,m:iron_ingot,m:iron_ingot,m:iron_ingot,,m:iron_ingot,m:iron_ingot,m:iron_ingot,m:iron_ingot" set value {recipe:"casing_iron",need:[2,2,2,2,0,2,2,2,2]}
data modify storage test: asset.recipe_index."m:copper_ingot,m:copper_ingot,m:copper_ingot,m:copper_ingot,,m:copper_ingot,m:copper_ingot,,m:copper_ingot" set value {recipe:"port_in",need:[1,1,1,1,0,1,1,0,1]}
data modify storage test: asset.recipe_index."m:copper_ingot,,m:copper_ingot,m:copper_ingot,,m:copper_ingot,m:copper_ingot,m:copper_ingot,m:copper_ingot" set value {recipe:"port_out",need:[1,0,1,1,0,1,1,1,1]}
data modify storage test: asset.recipe_index."m:iron_ingot,,m:iron_ingot,,m:iron_ingot,,,v:minecraft:stick," set value {recipe:"wrench",need:[1,0,1,0,1,0,0,1,0]}
data modify storage test: asset.recipe_index."m:iron_ingot,m:stone_dust,m:iron_ingot,m:stone_dust,m:steel,m:stone_dust,m:iron_ingot,m:stone_dust,m:iron_ingot" set value {recipe:"crusher_egg",need:[1,1,1,1,1,1,1,1,1]}
data modify storage test: asset.recipe_index."m:iron_ingot,m:stone_dust,m:iron_ingot,m:stone_dust,m:pure_copper,m:stone_dust,m:iron_ingot,m:stone_dust,m:iron_ingot" set value {recipe:"smelter_egg",need:[1,1,1,1,1,1,1,1,1]}
data modify storage test: asset.recipe_index."m:copper_ingot,m:copper_ingot,m:copper_ingot,,v:minecraft:stick,,,v:minecraft:stick," set value {recipe:"novice_pickaxe",need:[1,1,1,0,1,0,0,1,0]}
data modify storage test: asset.recipe_index."m:pure_copper,m:pure_copper,m:pure_copper,,v:minecraft:stick,,,v:minecraft:stick," set value {recipe:"miner_pickaxe",need:[1,1,1,0,1,0,0,1,0]}
data modify storage test: asset.recipe_index.",m:copper_ingot,m:copper_ingot,,v:minecraft:stick,,v:minecraft:stick,," set value {recipe:"copper_sickle",need:[0,1,1,0,1,0,1,0,0]}
data modify storage test: asset.recipe_index.",m:iron_ingot,m:iron_ingot,,v:minecraft:stick,,v:minecraft:stick,," set value {recipe:"iron_sickle",need:[0,1,1,0,1,0,1,0,0]}
data modify storage test: asset.recipe_index.",m:herb_leaf,,m:herb_leaf,m:earth_essence,m:herb_leaf,,m:herb_leaf," set value {recipe:"earth_seed",need:[0,1,0,1,1,1,0,1,0]}
data modify storage test: asset.recipe_index.",m:herb_leaf,,m:herb_leaf,m:water_essence,m:herb_leaf,,m:herb_leaf," set value {recipe:"water_seed",need:[0,1,0,1,1,1,0,1,0]}
data modify storage test: asset.recipe_index."m:herb_leaf,,,,,,,," set value {recipe:"wheat_seeds",need:[1,0,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:herb_leaf,,,,,,," set value {recipe:"wheat_seeds",need:[0,1,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,m:herb_leaf,,,,,," set value {recipe:"wheat_seeds",need:[0,0,1,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:herb_leaf,,,,," set value {recipe:"wheat_seeds",need:[0,0,0,1,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:herb_leaf,,,," set value {recipe:"wheat_seeds",need:[0,0,0,0,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,m:herb_leaf,,," set value {recipe:"wheat_seeds",need:[0,0,0,0,0,1,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:herb_leaf,," set value {recipe:"wheat_seeds",need:[0,0,0,0,0,0,1,0,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:herb_leaf," set value {recipe:"wheat_seeds",need:[0,0,0,0,0,0,0,1,0]}
data modify storage test: asset.recipe_index.",,,,,,,,m:herb_leaf" set value {recipe:"wheat_seeds",need:[0,0,0,0,0,0,0,0,1]}
data modify storage test: asset.recipe_index."m:medicinal_root,,,,,,,," set value {recipe:"carrot",need:[1,0,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:medicinal_root,,,,,,," set value {recipe:"carrot",need:[0,1,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,m:medicinal_root,,,,,," set value {recipe:"carrot",need:[0,0,1,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:medicinal_root,,,,," set value {recipe:"carrot",need:[0,0,0,1,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:medicinal_root,,,," set value {recipe:"carrot",need:[0,0,0,0,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,m:medicinal_root,,," set value {recipe:"carrot",need:[0,0,0,0,0,1,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:medicinal_root,," set value {recipe:"carrot",need:[0,0,0,0,0,0,1,0,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:medicinal_root," set value {recipe:"carrot",need:[0,0,0,0,0,0,0,1,0]}
data modify storage test: asset.recipe_index.",,,,,,,,m:medicinal_root" set value {recipe:"carrot",need:[0,0,0,0,0,0,0,0,1]}
data modify storage test: asset.recipe_index."m:medicinal_root,m:herb_leaf,,,,,,," set value {recipe:"potato",need:[1,1,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:medicinal_root,m:herb_leaf,,,,,," set value {recipe:"potato",need:[0,1,1,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:medicinal_root,m:herb_leaf,,,," set value {recipe:"potato",need:[0,0,0,1,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:medicinal_root,m:herb_leaf,,," set value {recipe:"potato",need:[0,0,0,0,1,1,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:medicinal_root,m:herb_leaf," set value {recipe:"potato",need:[0,0,0,0,0,0,1,1,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:medicinal_root,m:herb_leaf" set value {recipe:"potato",need:[0,0,0,0,0,0,0,1,1]}
data modify storage test: asset.recipe_index."m:flower_petal,,,,,,,," set value {recipe:"beetroot_seeds",need:[1,0,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:flower_petal,,,,,,," set value {recipe:"beetroot_seeds",need:[0,1,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,m:flower_petal,,,,,," set value {recipe:"beetroot_seeds",need:[0,0,1,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:flower_petal,,,,," set value {recipe:"beetroot_seeds",need:[0,0,0,1,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:flower_petal,,,," set value {recipe:"beetroot_seeds",need:[0,0,0,0,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,m:flower_petal,,," set value {recipe:"beetroot_seeds",need:[0,0,0,0,0,1,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:flower_petal,," set value {recipe:"beetroot_seeds",need:[0,0,0,0,0,0,1,0,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:flower_petal," set value {recipe:"beetroot_seeds",need:[0,0,0,0,0,0,0,1,0]}
data modify storage test: asset.recipe_index.",,,,,,,,m:flower_petal" set value {recipe:"beetroot_seeds",need:[0,0,0,0,0,0,0,0,1]}
data modify storage test: asset.recipe_index.",m:mana_shard,,m:mana_shard,m:bone,m:mana_shard,,m:mana_shard," set value {recipe:"power_rune",need:[0,1,0,1,1,1,0,1,0]}
data modify storage test: asset.recipe_index.",m:mana_shard,,m:mana_shard,m:goblin_hide,m:mana_shard,,m:mana_shard," set value {recipe:"guard_rune",need:[0,1,0,1,1,1,0,1,0]}
data modify storage test: asset.recipe_index.",m:mana_shard,,m:mana_shard,m:medicinal_root,m:mana_shard,,m:mana_shard," set value {recipe:"vigor_rune",need:[0,1,0,1,1,1,0,1,0]}
data modify storage test: asset.recipe_index.",m:mana_shard,,m:mana_shard,m:mana_shard,m:mana_shard,,m:mana_shard," set value {recipe:"mana_rune",need:[0,1,0,1,1,1,0,1,0]}
data modify storage test: asset.recipe_index."m:herb_leaf,,,m:small_fish,,,,," set value {recipe:"healing_potion",need:[1,0,0,1,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:herb_leaf,,,m:small_fish,,,," set value {recipe:"healing_potion",need:[0,1,0,0,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,m:herb_leaf,,,m:small_fish,,," set value {recipe:"healing_potion",need:[0,0,1,0,0,1,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:herb_leaf,,,m:small_fish,," set value {recipe:"healing_potion",need:[0,0,0,1,0,0,1,0,0]}
data modify storage test: asset.recipe_index.",,,,m:herb_leaf,,,m:small_fish," set value {recipe:"healing_potion",need:[0,0,0,0,1,0,0,1,0]}
data modify storage test: asset.recipe_index.",,,,,m:herb_leaf,,,m:small_fish" set value {recipe:"healing_potion",need:[0,0,0,0,0,1,0,0,1]}
data modify storage test: asset.recipe_index."m:mana_shard,m:stone_dust,,,,,,," set value {recipe:"mana_dust",need:[1,1,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:mana_shard,m:stone_dust,,,,,," set value {recipe:"mana_dust",need:[0,1,1,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:mana_shard,m:stone_dust,,,," set value {recipe:"mana_dust",need:[0,0,0,1,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:mana_shard,m:stone_dust,,," set value {recipe:"mana_dust",need:[0,0,0,0,1,1,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:mana_shard,m:stone_dust," set value {recipe:"mana_dust",need:[0,0,0,0,0,0,1,1,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:mana_shard,m:stone_dust" set value {recipe:"mana_dust",need:[0,0,0,0,0,0,0,1,1]}
data modify storage test: asset.recipe_index."m:bone,m:stone_dust,,,,,,," set value {recipe:"power_dust",need:[1,1,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:bone,m:stone_dust,,,,,," set value {recipe:"power_dust",need:[0,1,1,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:bone,m:stone_dust,,,," set value {recipe:"power_dust",need:[0,0,0,1,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:bone,m:stone_dust,,," set value {recipe:"power_dust",need:[0,0,0,0,1,1,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:bone,m:stone_dust," set value {recipe:"power_dust",need:[0,0,0,0,0,0,1,1,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:bone,m:stone_dust" set value {recipe:"power_dust",need:[0,0,0,0,0,0,0,1,1]}
data modify storage test: asset.recipe_index.",m:flower_petal,,m:flower_petal,m:big_fish,m:flower_petal,,m:flower_petal," set value {recipe:"revive_feather",need:[0,1,0,1,1,1,0,1,0]}
data modify storage test: asset.recipe_index."m:earth_essence,m:earth_essence,m:earth_essence,m:earth_essence,,m:earth_essence,m:earth_essence,m:earth_essence,m:earth_essence" set value {recipe:"earth_essence_iron",need:[1,1,1,1,0,1,1,1,1]}
data modify storage test: asset.recipe_index."m:water_essence,m:water_essence,m:water_essence,m:water_essence,,m:water_essence,m:water_essence,m:water_essence,m:water_essence" set value {recipe:"water_essence_mana",need:[1,1,1,1,0,1,1,1,1]}
data modify storage test: asset.recipe_index."m:twig,m:twig,m:twig,m:twig,m:copper_ingot,m:twig,m:twig,m:twig,m:twig" set value {recipe:"crafter_egg",need:[1,1,1,1,1,1,1,1,1]}
data modify storage test: asset.recipe_index."o:copper,,,,,,,," set value {recipe:"copper_ingot_simple",need:[3,0,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",o:copper,,,,,,," set value {recipe:"copper_ingot_simple",need:[0,3,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,o:copper,,,,,," set value {recipe:"copper_ingot_simple",need:[0,0,3,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,o:copper,,,,," set value {recipe:"copper_ingot_simple",need:[0,0,0,3,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,o:copper,,,," set value {recipe:"copper_ingot_simple",need:[0,0,0,0,3,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,o:copper,,," set value {recipe:"copper_ingot_simple",need:[0,0,0,0,0,3,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,o:copper,," set value {recipe:"copper_ingot_simple",need:[0,0,0,0,0,0,3,0,0]}
data modify storage test: asset.recipe_index.",,,,,,,o:copper," set value {recipe:"copper_ingot_simple",need:[0,0,0,0,0,0,0,3,0]}
data modify storage test: asset.recipe_index.",,,,,,,,o:copper" set value {recipe:"copper_ingot_simple",need:[0,0,0,0,0,0,0,0,3]}
data modify storage test: asset.recipe_index."o:iron,,,,,,,," set value {recipe:"iron_ingot_simple",need:[3,0,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",o:iron,,,,,,," set value {recipe:"iron_ingot_simple",need:[0,3,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,o:iron,,,,,," set value {recipe:"iron_ingot_simple",need:[0,0,3,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,o:iron,,,,," set value {recipe:"iron_ingot_simple",need:[0,0,0,3,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,o:iron,,,," set value {recipe:"iron_ingot_simple",need:[0,0,0,0,3,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,o:iron,,," set value {recipe:"iron_ingot_simple",need:[0,0,0,0,0,3,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,o:iron,," set value {recipe:"iron_ingot_simple",need:[0,0,0,0,0,0,3,0,0]}
data modify storage test: asset.recipe_index.",,,,,,,o:iron," set value {recipe:"iron_ingot_simple",need:[0,0,0,0,0,0,0,3,0]}
data modify storage test: asset.recipe_index.",,,,,,,,o:iron" set value {recipe:"iron_ingot_simple",need:[0,0,0,0,0,0,0,0,3]}
data modify storage test: asset.recipe_index."m:copper_ingot,,,,,,,," set value {recipe:"pure_copper_simple",need:[3,0,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:copper_ingot,,,,,,," set value {recipe:"pure_copper_simple",need:[0,3,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,m:copper_ingot,,,,,," set value {recipe:"pure_copper_simple",need:[0,0,3,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:copper_ingot,,,,," set value {recipe:"pure_copper_simple",need:[0,0,0,3,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:copper_ingot,,,," set value {recipe:"pure_copper_simple",need:[0,0,0,0,3,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,m:copper_ingot,,," set value {recipe:"pure_copper_simple",need:[0,0,0,0,0,3,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:copper_ingot,," set value {recipe:"pure_copper_simple",need:[0,0,0,0,0,0,3,0,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:copper_ingot," set value {recipe:"pure_copper_simple",need:[0,0,0,0,0,0,0,3,0]}
data modify storage test: asset.recipe_index.",,,,,,,,m:copper_ingot" set value {recipe:"pure_copper_simple",need:[0,0,0,0,0,0,0,0,3]}
data modify storage test: asset.recipe_index."m:iron_ingot,v:minecraft:coal,m:iron_ingot,,,,,," set value {recipe:"steel_simple",need:[3,1,3,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:iron_ingot,v:minecraft:coal,m:iron_ingot,,," set value {recipe:"steel_simple",need:[0,0,0,3,1,3,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:iron_ingot,v:minecraft:coal,m:iron_ingot" set value {recipe:"steel_simple",need:[0,0,0,0,0,0,3,1,3]}
data modify storage test: asset.recipe_index."m:iron_ingot,m:bone_char,m:iron_ingot,,,,,," set value {recipe:"steel_bone_simple",need:[3,1,3,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:iron_ingot,m:bone_char,m:iron_ingot,,," set value {recipe:"steel_bone_simple",need:[0,0,0,3,1,3,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:iron_ingot,m:bone_char,m:iron_ingot" set value {recipe:"steel_bone_simple",need:[0,0,0,0,0,0,3,1,3]}
data modify storage test: asset.recipe_index."m:bone,,,,,,,," set value {recipe:"bone_char_simple",need:[6,0,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:bone,,,,,,," set value {recipe:"bone_char_simple",need:[0,6,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,m:bone,,,,,," set value {recipe:"bone_char_simple",need:[0,0,6,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:bone,,,,," set value {recipe:"bone_char_simple",need:[0,0,0,6,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:bone,,,," set value {recipe:"bone_char_simple",need:[0,0,0,0,6,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,m:bone,,," set value {recipe:"bone_char_simple",need:[0,0,0,0,0,6,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:bone,," set value {recipe:"bone_char_simple",need:[0,0,0,0,0,0,6,0,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:bone," set value {recipe:"bone_char_simple",need:[0,0,0,0,0,0,0,6,0]}
data modify storage test: asset.recipe_index.",,,,,,,,m:bone" set value {recipe:"bone_char_simple",need:[0,0,0,0,0,0,0,0,6]}
data modify storage test: asset.recipe_index."m:goblin_hide,m:twig,m:goblin_hide,,,,,," set value {recipe:"leather_simple",need:[2,4,2,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:goblin_hide,m:twig,m:goblin_hide,,," set value {recipe:"leather_simple",need:[0,0,0,2,4,2,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:goblin_hide,m:twig,m:goblin_hide" set value {recipe:"leather_simple",need:[0,0,0,0,0,0,2,4,2]}
data modify storage test: asset.recipe_index."m:mana_shard,,,,,,,," set value {recipe:"mana_crystal_simple",need:[6,0,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:mana_shard,,,,,,," set value {recipe:"mana_crystal_simple",need:[0,6,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,m:mana_shard,,,,,," set value {recipe:"mana_crystal_simple",need:[0,0,6,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:mana_shard,,,,," set value {recipe:"mana_crystal_simple",need:[0,0,0,6,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:mana_shard,,,," set value {recipe:"mana_crystal_simple",need:[0,0,0,0,6,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,m:mana_shard,,," set value {recipe:"mana_crystal_simple",need:[0,0,0,0,0,6,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:mana_shard,," set value {recipe:"mana_crystal_simple",need:[0,0,0,0,0,0,6,0,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:mana_shard," set value {recipe:"mana_crystal_simple",need:[0,0,0,0,0,0,0,6,0]}
data modify storage test: asset.recipe_index.",,,,,,,,m:mana_shard" set value {recipe:"mana_crystal_simple",need:[0,0,0,0,0,0,0,0,6]}
data modify storage test: asset.recipe_index."m:serpent_gland,,,,,,,," set value {recipe:"strong_poison_simple",need:[3,0,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:serpent_gland,,,,,,," set value {recipe:"strong_poison_simple",need:[0,3,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,m:serpent_gland,,,,,," set value {recipe:"strong_poison_simple",need:[0,0,3,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:serpent_gland,,,,," set value {recipe:"strong_poison_simple",need:[0,0,0,3,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:serpent_gland,,,," set value {recipe:"strong_poison_simple",need:[0,0,0,0,3,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,m:serpent_gland,,," set value {recipe:"strong_poison_simple",need:[0,0,0,0,0,3,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:serpent_gland,," set value {recipe:"strong_poison_simple",need:[0,0,0,0,0,0,3,0,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:serpent_gland," set value {recipe:"strong_poison_simple",need:[0,0,0,0,0,0,0,3,0]}
data modify storage test: asset.recipe_index.",,,,,,,,m:serpent_gland" set value {recipe:"strong_poison_simple",need:[0,0,0,0,0,0,0,0,3]}
data modify storage test: asset.recipe_index.",m:steel,,m:serpent_scale,m:serpent_gland,m:serpent_scale,,m:steel," set value {recipe:"serpent_steel_simple",need:[0,3,0,3,3,3,0,3,0]}
data modify storage test: asset.recipe_index.",m:mana_crystal,,m:mana_crystal,m:steel,m:mana_crystal,,m:mana_crystal," set value {recipe:"aoe_core",need:[0,1,0,1,1,1,0,1,0]}
data modify storage test: asset.recipe_index.",m:copper_ingot,,m:copper_ingot,,m:copper_ingot,,m:copper_ingot," set value {recipe:"cell_empty",need:[0,1,0,1,0,1,0,1,0]}
data modify storage test: asset.recipe_index."m:iron_ingot,,m:iron_ingot,,m:iron_ingot,,,," set value {recipe:"water_bucket",need:[1,0,1,0,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:iron_ingot,,m:iron_ingot,,m:iron_ingot," set value {recipe:"water_bucket",need:[0,0,0,1,0,1,0,1,0]}
data modify storage test: asset.recipe_index."m:twig,,,m:twig,,,,," set value {recipe:"vanilla_stick",need:[1,0,0,1,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:twig,,,m:twig,,,," set value {recipe:"vanilla_stick",need:[0,1,0,0,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,m:twig,,,m:twig,,," set value {recipe:"vanilla_stick",need:[0,0,1,0,0,1,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:twig,,,m:twig,," set value {recipe:"vanilla_stick",need:[0,0,0,1,0,0,1,0,0]}
data modify storage test: asset.recipe_index.",,,,m:twig,,,m:twig," set value {recipe:"vanilla_stick",need:[0,0,0,0,1,0,0,1,0]}
data modify storage test: asset.recipe_index.",,,,,m:twig,,,m:twig" set value {recipe:"vanilla_stick",need:[0,0,0,0,0,1,0,0,1]}
data modify storage test: asset.recipe_index."m:twig,m:twig,,,,,,," set value {recipe:"stick",need:[2,2,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:twig,m:twig,,,,,," set value {recipe:"stick",need:[0,2,2,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:twig,m:twig,,,," set value {recipe:"stick",need:[0,0,0,2,2,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:twig,m:twig,,," set value {recipe:"stick",need:[0,0,0,0,2,2,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:twig,m:twig," set value {recipe:"stick",need:[0,0,0,0,0,0,2,2,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:twig,m:twig" set value {recipe:"stick",need:[0,0,0,0,0,0,0,2,2]}
data modify storage test: asset.recipe_index."m:iron_ingot,m:copper_ingot,m:iron_ingot,m:copper_ingot,m:cell_empty,m:copper_ingot,m:iron_ingot,m:copper_ingot,m:iron_ingot" set value {recipe:"washer_egg",need:[1,1,1,1,1,1,1,1,1]}
data modify storage test: asset.recipe_index."m:iron_ingot,m:copper_ingot,m:iron_ingot,m:copper_ingot,m:steel,m:copper_ingot,m:iron_ingot,m:copper_ingot,m:iron_ingot" set value {recipe:"centrifuge_egg",need:[1,1,1,1,1,1,1,1,1]}
data modify storage test: asset.recipe_index."m:iron_ingot,m:twig,m:iron_ingot,m:twig,m:cell_empty,m:twig,m:iron_ingot,m:twig,m:iron_ingot" set value {recipe:"extractor_egg",need:[1,1,1,1,1,1,1,1,1]}
data modify storage test: asset.recipe_index."m:copper_ingot,m:cell_empty,m:copper_ingot,m:cell_empty,m:pure_copper,m:cell_empty,m:copper_ingot,m:cell_empty,m:copper_ingot" set value {recipe:"still_egg",need:[1,1,1,1,1,1,1,1,1]}
data modify storage test: asset.recipe_index."m:iron_ingot,m:slag,m:iron_ingot,m:slag,m:steel,m:slag,m:iron_ingot,m:slag,m:iron_ingot" set value {recipe:"alloy_egg",need:[1,1,1,1,1,1,1,1,1]}
data modify storage test: asset.recipe_index."m:iron_ingot,m:cell_empty,m:iron_ingot,m:cell_empty,m:pure_copper,m:cell_empty,m:iron_ingot,m:cell_empty,m:iron_ingot" set value {recipe:"cooler_egg",need:[1,1,1,1,1,1,1,1,1]}
data modify storage test: asset.recipe_index.",m:herb_leaf,,m:herb_leaf,m:stone_dust,m:herb_leaf,,m:herb_leaf," set value {recipe:"earth_seed_first",need:[0,1,0,1,8,1,0,1,0]}
data modify storage test: asset.recipe_index.",m:herb_leaf,,m:herb_leaf,m:small_fish,m:herb_leaf,,m:herb_leaf," set value {recipe:"water_seed_first",need:[0,1,0,1,4,1,0,1,0]}
data modify storage test: asset.recipe_index."m:cell_empty,v:minecraft:water_bucket,,,,,,," set value {recipe:"cell_water",need:[8,1,0,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",m:cell_empty,v:minecraft:water_bucket,,,,,," set value {recipe:"cell_water",need:[0,8,1,0,0,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,m:cell_empty,v:minecraft:water_bucket,,,," set value {recipe:"cell_water",need:[0,0,0,8,1,0,0,0,0]}
data modify storage test: asset.recipe_index.",,,,m:cell_empty,v:minecraft:water_bucket,,," set value {recipe:"cell_water",need:[0,0,0,0,8,1,0,0,0]}
data modify storage test: asset.recipe_index.",,,,,,m:cell_empty,v:minecraft:water_bucket," set value {recipe:"cell_water",need:[0,0,0,0,0,0,8,1,0]}
data modify storage test: asset.recipe_index.",,,,,,,m:cell_empty,v:minecraft:water_bucket" set value {recipe:"cell_water",need:[0,0,0,0,0,0,0,8,1]}
data modify storage test: asset.recipe_index."m:twig,m:twig,m:twig,m:twig,m:mana_shard,m:twig,m:twig,m:twig,m:twig" set value {recipe:"disassembler_egg",need:[1,1,1,1,1,1,1,1,1]}
