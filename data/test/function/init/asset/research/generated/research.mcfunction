#> test:init/asset/research/generated/research
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 研究(スプレッドシートの「観測」「研究」タブ)。asset.scan.<id> / asset.scan_ids / asset.scan_{entity,block,item}(調べるときの照合用)、
# asset.research.<id> / asset.research_ids。調べるのは test:research/scan/、研究はメニューの Dialog(test:research/ui/)
# @within function test:init/**

data modify storage test: asset.scan.goblin set value {id:"goblin",name:"ゴブリン",kind:"enemy",target:"goblin",aspects:[{id:"earth",label:"土",color:"gold",n:2},{id:"metal",label:"金",color:"gray",n:2}],gain:"土+2 金+2"}
data modify storage test: asset.scan_ids append value "goblin"
data modify storage test: asset.scan.cow set value {id:"cow",name:"牛",kind:"entity",target:"cow",aspects:[{id:"wood",label:"木",color:"green",n:2}],gain:"木+2"}
data modify storage test: asset.scan_ids append value "cow"
data modify storage test: asset.scan.iron_ore set value {id:"iron_ore",name:"鉄鉱石",kind:"block",target:"iron_ore",aspects:[{id:"metal",label:"金",color:"gray",n:3}],gain:"金+3"}
data modify storage test: asset.scan_ids append value "iron_ore"
data modify storage test: asset.scan.herb set value {id:"herb",name:"薬草の茂み",kind:"gather",target:"herb",aspects:[{id:"wood",label:"木",color:"green",n:3},{id:"water",label:"水",color:"aqua",n:1}],gain:"木+3 水+1"}
data modify storage test: asset.scan_ids append value "herb"
data modify storage test: asset.scan.bone set value {id:"bone",name:"骨の欠片",kind:"item",target:"bone",aspects:[{id:"earth",label:"土",color:"gold",n:1},{id:"moon",label:"月",color:"blue",n:1}],gain:"土+1 月+1"}
data modify storage test: asset.scan_ids append value "bone"
data modify storage test: asset.scan.wisp set value {id:"wisp",name:"ウィスプ",kind:"enemy",target:"wisp",aspects:[{id:"sun",label:"日",color:"yellow",n:3},{id:"moon",label:"月",color:"blue",n:3}],gain:"日+3 月+3"}
data modify storage test: asset.scan_ids append value "wisp"
data modify storage test: asset.scan.golem set value {id:"golem",name:"ゴーレム",kind:"enemy",target:"golem",aspects:[{id:"earth",label:"土",color:"gold",n:3},{id:"metal",label:"金",color:"gray",n:3}],gain:"土+3 金+3"}
data modify storage test: asset.scan_ids append value "golem"
data modify storage test: asset.scan.serpent set value {id:"serpent",name:"大蛇",kind:"enemy",target:"serpent",aspects:[{id:"water",label:"水",color:"aqua",n:3},{id:"venom",label:"毒",color:"dark_green",n:3}],gain:"水+3 毒+3"}
data modify storage test: asset.scan_ids append value "serpent"
data modify storage test: asset.scan.bush set value {id:"bush",name:"低木",kind:"gather",target:"bush",aspects:[{id:"wood",label:"木",color:"green",n:3},{id:"sun",label:"日",color:"yellow",n:1}],gain:"木+3 日+1"}
data modify storage test: asset.scan_ids append value "bush"
data modify storage test: asset.scan.night_fish set value {id:"night_fish",name:"夜の魚",kind:"item",target:"night_fish",aspects:[{id:"water",label:"水",color:"aqua",n:1},{id:"moon",label:"月",color:"blue",n:3}],gain:"水+1 月+3"}
data modify storage test: asset.scan_ids append value "night_fish"
data modify storage test: asset.scan_entity set value [{id:"goblin",sel:"tag=goblin"},{id:"wisp",sel:"tag=wisp"},{id:"golem",sel:"tag=golem"},{id:"serpent",sel:"tag=serpent"},{id:"herb",sel:"type=minecraft:interaction,tag=gather_point,nbt={data:{gather:{type:\"herb\"}}}"},{id:"bush",sel:"type=minecraft:interaction,tag=gather_point,nbt={data:{gather:{type:\"bush\"}}}"},{id:"cow",sel:"type=minecraft:cow"}]
data modify storage test: asset.scan_block set value [{id:"iron_ore",block:"minecraft:iron_ore"}]
data modify storage test: asset.scan_item set value [{id:"bone",pred:"*[minecraft:custom_data~{test:{material:{kind:\"bone\"}}}]"},{id:"night_fish",pred:"*[minecraft:custom_data~{test:{material:{kind:\"night_fish\"}}}]"}]
data modify storage test: asset.research.magic_self set value {id:"magic_self",name:"自己",icon:"glass_bottle",cost:1,pre:[],scans:[],aspects:[{id:"sun",label:"日",color:"yellow",n:3}],unlock:[{kind:"magic",id:"self",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_self"
data modify storage test: asset.research.magic_projectile set value {id:"magic_projectile",name:"投射",icon:"snowball",cost:1,pre:[],scans:[],aspects:[{id:"water",label:"水",color:"aqua",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"projectile",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_projectile"
data modify storage test: asset.research.magic_aoe set value {id:"magic_aoe",name:"範囲",icon:"tnt",cost:1,pre:[],scans:[],aspects:[{id:"sun",label:"日",color:"yellow",n:2},{id:"moon",label:"月",color:"blue",n:2}],unlock:[{kind:"magic",id:"aoe",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_aoe"
data modify storage test: asset.research.magic_fire set value {id:"magic_fire",name:"火炎",icon:"fire_charge",cost:1,pre:[],scans:[],aspects:[{id:"fire",label:"火",color:"red",n:3}],unlock:[{kind:"magic",id:"fire",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_fire"
data modify storage test: asset.research.magic_water set value {id:"magic_water",name:"水流",icon:"water_bucket",cost:1,pre:[],scans:[],aspects:[{id:"water",label:"水",color:"aqua",n:3}],unlock:[{kind:"magic",id:"water",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_water"
data modify storage test: asset.research.magic_wood set value {id:"magic_wood",name:"樹木",icon:"oak_sapling",cost:1,pre:[],scans:[],aspects:[{id:"wood",label:"木",color:"green",n:3}],unlock:[{kind:"magic",id:"wood",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_wood"
data modify storage test: asset.research.magic_metal set value {id:"magic_metal",name:"金属",icon:"iron_ingot",cost:1,pre:[],scans:[],aspects:[{id:"metal",label:"金",color:"gray",n:3}],unlock:[{kind:"magic",id:"metal",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_metal"
data modify storage test: asset.research.magic_earth set value {id:"magic_earth",name:"大地",icon:"clay_ball",cost:1,pre:[],scans:[],aspects:[{id:"earth",label:"土",color:"gold",n:3}],unlock:[{kind:"magic",id:"earth",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_earth"
data modify storage test: asset.research.magic_atk set value {id:"magic_atk",name:"威力上昇",icon:"redstone",cost:1,pre:[],scans:[],aspects:[{id:"fire",label:"火",color:"red",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"atk",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk"
data modify storage test: asset.research.magic_atk_hp set value {id:"magic_atk_hp",name:"HP威力上昇",icon:"red_dye",cost:1,pre:[],scans:[],aspects:[{id:"fire",label:"火",color:"red",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"atk_hp",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk_hp"
data modify storage test: asset.research.magic_atk_mp set value {id:"magic_atk_mp",name:"MP威力上昇",icon:"lapis_lazuli",cost:1,pre:[],scans:[],aspects:[{id:"fire",label:"火",color:"red",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"atk_mp",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk_mp"
data modify storage test: asset.research.magic_atk_def set value {id:"magic_atk_def",name:"防御威力上昇",icon:"iron_nugget",cost:1,pre:[],scans:[],aspects:[{id:"fire",label:"火",color:"red",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"atk_def",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk_def"
data modify storage test: asset.research.magic_gravity set value {id:"magic_gravity",name:"重力",icon:"feather",cost:1,pre:[],scans:[],aspects:[{id:"earth",label:"土",color:"gold",n:2},{id:"moon",label:"月",color:"blue",n:2}],unlock:[{kind:"magic",id:"gravity",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_gravity"
data modify storage test: asset.research.magic_heal set value {id:"magic_heal",name:"回復",icon:"ghast_tear",cost:1,pre:[],scans:[],aspects:[{id:"water",label:"水",color:"aqua",n:2},{id:"wood",label:"木",color:"green",n:2}],unlock:[{kind:"magic",id:"heal",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_heal"
data modify storage test: asset.research.magic_shield set value {id:"magic_shield",name:"シールド",icon:"shield",cost:1,pre:[],scans:[],aspects:[{id:"metal",label:"金",color:"gray",n:2},{id:"earth",label:"土",color:"gold",n:2}],unlock:[{kind:"magic",id:"shield",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_shield"
data modify storage test: asset.research.magic_revive set value {id:"magic_revive",name:"蘇生",icon:"totem_of_undying",cost:1,pre:[],scans:[],aspects:[{id:"life",label:"命",color:"green",n:1},{id:"light",label:"明",color:"yellow",n:1}],unlock:[{kind:"magic",id:"revive",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_revive"
data modify storage test: asset.research.magic_range set value {id:"magic_range",name:"範囲拡大",icon:"ender_pearl",cost:1,pre:[],scans:[],aspects:[{id:"sun",label:"日",color:"yellow",n:2},{id:"moon",label:"月",color:"blue",n:2}],unlock:[{kind:"magic",id:"range",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_range"
data modify storage test: asset.research.magic_atk_up set value {id:"magic_atk_up",name:"攻撃力上昇",icon:"blaze_rod",cost:1,pre:[],scans:[],aspects:[{id:"fire",label:"火",color:"red",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"atk_up",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk_up"
data modify storage test: asset.research.magic_poison set value {id:"magic_poison",name:"毒",icon:"spider_eye",cost:1,pre:[],scans:[],aspects:[{id:"wood",label:"木",color:"green",n:2},{id:"moon",label:"月",color:"blue",n:2}],unlock:[{kind:"magic",id:"poison",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_poison"
data modify storage test: asset.research.magic_speed_up set value {id:"magic_speed_up",name:"加速",icon:"sugar",cost:1,pre:[],scans:[],aspects:[{id:"water",label:"水",color:"aqua",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"speed_up",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_speed_up"
data modify storage test: asset.research.magic_jump_up set value {id:"magic_jump_up",name:"跳躍",icon:"rabbit_foot",cost:1,pre:[],scans:[],aspects:[{id:"water",label:"水",color:"aqua",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"jump_up",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_jump_up"
data modify storage test: asset.research.magic_dash set value {id:"magic_dash",name:"ダッシュ",icon:"phantom_membrane",cost:1,pre:[],scans:[],aspects:[{id:"water",label:"水",color:"aqua",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"dash",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_dash"
data modify storage test: asset.research.earth_crop set value {id:"earth_crop",name:"土の作物",icon:"melon_seeds",cost:1,pre:[],scans:["herb"],aspects:[{id:"wood",label:"木",color:"green",n:3}],unlock:[{kind:"crop",id:"earth_crop",path:"unlock.crop"}],desc:"土の作物の種を植えられるようになる"}
data modify storage test: asset.research_ids append value "earth_crop"
data modify storage test: asset.research.water_crop set value {id:"water_crop",name:"水の作物",icon:"pumpkin_seeds",cost:1,pre:["earth_crop"],scans:[],aspects:[{id:"water",label:"水",color:"aqua",n:1},{id:"wood",label:"木",color:"green",n:3}],unlock:[{kind:"crop",id:"water_crop",path:"unlock.crop"}]}
data modify storage test: asset.research_ids append value "water_crop"
data modify storage test: asset.research.crusher set value {id:"crusher",name:"粉砕機",icon:"lodestone",cost:1,pre:[],scans:["goblin","iron_ore"],aspects:[{id:"metal",label:"金",color:"gray",n:3}],unlock:[{kind:"machine",id:"crusher",path:"unlock.machine"},{kind:"recipe",id:"crusher_egg",path:"unlock.recipe"}],desc:"粉砕機を置けるようになる"}
data modify storage test: asset.research_ids append value "crusher"
data modify storage test: asset.research.smelter set value {id:"smelter",name:"精錬炉",icon:"waxed_chiseled_copper",cost:2,pre:["crusher"],scans:["bone"],aspects:[{id:"metal",label:"金",color:"gray",n:3},{id:"fire",label:"火",color:"red",n:3}],unlock:[{kind:"machine",id:"smelter",path:"unlock.machine"},{kind:"recipe",id:"smelter_egg",path:"unlock.recipe"},{kind:"recipe",id:"casing_iron",path:"unlock.recipe"}]}
data modify storage test: asset.research_ids append value "smelter"
data modify storage test: asset.research.magic_place set value {id:"magic_place",name:"設置",icon:"lodestone",cost:1,pre:[],scans:[],aspects:[{id:"sun",label:"日",color:"yellow",n:2},{id:"moon",label:"月",color:"blue",n:2}],unlock:[{kind:"magic",id:"place",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_place"
data modify storage test: asset.research.magic_on_land set value {id:"magic_on_land",name:"着弾で",icon:"arrow",cost:1,pre:[],scans:[],aspects:[{id:"void",label:"空",color:"dark_purple",n:1},{id:"thunder",label:"雷",color:"light_purple",n:1}],unlock:[{kind:"magic",id:"on_land",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_on_land"
data modify storage test: asset.research.magic_on_recast set value {id:"magic_on_recast",name:"再使用で",icon:"lever",cost:1,pre:[],scans:[],aspects:[{id:"void",label:"空",color:"dark_purple",n:1},{id:"thunder",label:"雷",color:"light_purple",n:1}],unlock:[{kind:"magic",id:"on_recast",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_on_recast"
data modify storage test: asset.research.magic_on_touch set value {id:"magic_on_touch",name:"接触で",icon:"tripwire_hook",cost:1,pre:[],scans:[],aspects:[{id:"void",label:"空",color:"dark_purple",n:1},{id:"thunder",label:"雷",color:"light_purple",n:1}],unlock:[{kind:"magic",id:"on_touch",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_on_touch"
data modify storage test: asset.research.magic_on_timer set value {id:"magic_on_timer",name:"時間で",icon:"clock",cost:1,pre:[],scans:[],aspects:[{id:"void",label:"空",color:"dark_purple",n:1},{id:"wind",label:"風",color:"aqua",n:1}],unlock:[{kind:"magic",id:"on_timer",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_on_timer"
data modify storage test: asset.research.magic_blast set value {id:"magic_blast",name:"爆風",icon:"wind_charge",cost:1,pre:[],scans:[],aspects:[{id:"water",label:"水",color:"aqua",n:2},{id:"sun",label:"日",color:"yellow",n:2}],unlock:[{kind:"magic",id:"blast",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_blast"
data modify storage test: asset.research.magic_continuous set value {id:"magic_continuous",name:"継続",icon:"soul_lantern",cost:1,pre:[],scans:[],aspects:[{id:"void",label:"空",color:"dark_purple",n:1},{id:"wind",label:"風",color:"aqua",n:1}],unlock:[{kind:"magic",id:"continuous",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_continuous"
data modify storage test: asset.research.magic_homing set value {id:"magic_homing",name:"追尾",icon:"ender_eye",cost:1,pre:[],scans:[],aspects:[{id:"fire",label:"火",color:"red",n:2},{id:"wood",label:"木",color:"green",n:2}],unlock:[{kind:"magic",id:"homing",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_homing"
data modify storage test: asset.research.magic_periodic set value {id:"magic_periodic",name:"一定間隔",icon:"repeater",cost:1,pre:[],scans:[],aspects:[{id:"void",label:"空",color:"dark_purple",n:1},{id:"wind",label:"風",color:"aqua",n:1}],unlock:[{kind:"magic",id:"periodic",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_periodic"
data modify storage test: asset.research.archmage_study set value {id:"archmage_study",name:"大魔導の研究",icon:"amethyst_shard",cost:2,pre:["magic_projectile"],scans:[],aspects:[{id:"water",label:"水",color:"aqua",n:5},{id:"fire",label:"火",color:"red",n:5}],unlock:[],desc:"大魔導士になれるようになる"}
data modify storage test: asset.research_ids append value "archmage_study"
data modify storage test: asset.research.blood_study set value {id:"blood_study",name:"血の魔術の研究",icon:"nether_wart",cost:2,pre:["magic_heal"],scans:["goblin"],aspects:[{id:"wood",label:"木",color:"green",n:5},{id:"metal",label:"金",color:"gray",n:5}],unlock:[],desc:"血魔術師になれるようになる"}
data modify storage test: asset.research_ids append value "blood_study"
data modify storage test: asset.research.magic_arc set value {id:"magic_arc",name:"連鎖",icon:"lightning_rod",cost:1,pre:[],scans:[],aspects:[{id:"fire",label:"火",color:"red",n:2},{id:"metal",label:"金",color:"gray",n:2}],unlock:[{kind:"magic",id:"arc",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_arc"
data modify storage test: asset.research.washer set value {id:"washer",name:"洗浄槽",icon:"dark_prismarine",cost:1,pre:["crusher"],scans:[],aspects:[],unlock:[{kind:"machine",id:"washer",path:"unlock.machine"},{kind:"recipe",id:"washer_egg",path:"unlock.recipe"}],desc:"原石を洗い、革や鱗を液体に漬ける"}
data modify storage test: asset.research_ids append value "washer"
data modify storage test: asset.research.centrifuge set value {id:"centrifuge",name:"遠心分離機",icon:"chiseled_tuff_bricks",cost:1,pre:["washer"],scans:[],aspects:[],unlock:[{kind:"machine",id:"centrifuge",path:"unlock.machine"},{kind:"recipe",id:"centrifuge_egg",path:"unlock.recipe"}],desc:"洗ったものを選り分ける"}
data modify storage test: asset.research_ids append value "centrifuge"
data modify storage test: asset.research.extractor set value {id:"extractor",name:"抽出機",icon:"chiseled_polished_blackstone",cost:1,pre:["smelter"],scans:[],aspects:[],unlock:[{kind:"machine",id:"extractor",path:"unlock.machine"},{kind:"recipe",id:"extractor_egg",path:"unlock.recipe"}],desc:"草木や毒腺から液体を取り出す"}
data modify storage test: asset.research_ids append value "extractor"
data modify storage test: asset.research.still set value {id:"still",name:"蒸留塔",icon:"chiseled_quartz_block",cost:1,pre:["extractor"],scans:[],aspects:[],unlock:[{kind:"machine",id:"still",path:"unlock.machine"},{kind:"recipe",id:"still_egg",path:"unlock.recipe"}],desc:"毒液を酸と濃い毒に分ける"}
data modify storage test: asset.research_ids append value "still"
data modify storage test: asset.research.alloy set value {id:"alloy",name:"合金炉",icon:"gilded_blackstone",cost:1,pre:["smelter"],scans:[],aspects:[],unlock:[{kind:"machine",id:"alloy",path:"unlock.machine"},{kind:"recipe",id:"alloy_egg",path:"unlock.recipe"}],desc:"2つの素材を溶かし合わせる"}
data modify storage test: asset.research_ids append value "alloy"
data modify storage test: asset.research.cooler set value {id:"cooler",name:"冷却槽",icon:"blue_ice",cost:1,pre:["alloy"],scans:[],aspects:[],unlock:[{kind:"machine",id:"cooler",path:"unlock.machine"},{kind:"recipe",id:"cooler_egg",path:"unlock.recipe"}],desc:"水で冷やして仕上げる"}
data modify storage test: asset.research_ids append value "cooler"
