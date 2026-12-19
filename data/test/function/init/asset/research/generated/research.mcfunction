#> test:init/asset/research/generated/research
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 研究(スプレッドシートの「観測」「研究」タブ)。asset.scan.<id> / asset.scan_ids / asset.scan_{entity,block,item}(調べるときの照合用)、
# asset.research.<id> / asset.research_ids、asset.knowledge_types(知識の6属性)。調べるのは test:research/scan/、研究はメニューの Dialog(test:research/ui/)
# @within function test:init/**

data modify storage test: asset.knowledge_types set value [{id:"physics",label:"物理"},{id:"fire",label:"火"},{id:"water",label:"水"},{id:"wood",label:"木"},{id:"metal",label:"金"},{id:"earth",label:"土"}]
data modify storage test: asset.scan.goblin set value {id:"goblin",name:"ゴブリン",kind:"enemy",target:"goblin",knowledge:[{el:"earth",label:"土",n:2},{el:"physics",label:"物理",n:2}],gain:"土+2 物理+2"}
data modify storage test: asset.scan_ids append value "goblin"
data modify storage test: asset.scan.cow set value {id:"cow",name:"牛",kind:"entity",target:"cow",knowledge:[{el:"wood",label:"木",n:2}],gain:"木+2"}
data modify storage test: asset.scan_ids append value "cow"
data modify storage test: asset.scan.iron_ore set value {id:"iron_ore",name:"鉄鉱石",kind:"block",target:"iron_ore",knowledge:[{el:"metal",label:"金",n:3}],gain:"金+3"}
data modify storage test: asset.scan_ids append value "iron_ore"
data modify storage test: asset.scan.herb set value {id:"herb",name:"薬草の茂み",kind:"gather",target:"herb",knowledge:[{el:"wood",label:"木",n:3},{el:"water",label:"水",n:1}],gain:"木+3 水+1"}
data modify storage test: asset.scan_ids append value "herb"
data modify storage test: asset.scan.bone set value {id:"bone",name:"骨の欠片",kind:"item",target:"bone",knowledge:[{el:"physics",label:"物理",n:1},{el:"earth",label:"土",n:1}],gain:"物理+1 土+1"}
data modify storage test: asset.scan_ids append value "bone"
data modify storage test: asset.scan_entity set value [{id:"goblin",sel:"tag=goblin"},{id:"herb",sel:"type=minecraft:interaction,tag=gather_point,nbt={data:{gather:{type:\"herb\"}}}"},{id:"cow",sel:"type=minecraft:cow"}]
data modify storage test: asset.scan_block set value [{id:"iron_ore",block:"minecraft:iron_ore"}]
data modify storage test: asset.scan_item set value [{id:"bone",pred:"*[minecraft:custom_data~{test:{material:{kind:\"bone\"}}}]"}]
data modify storage test: asset.research.magic_self set value {id:"magic_self",name:"自己",icon:"glass_bottle",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"self",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_self"
data modify storage test: asset.research.magic_projectile set value {id:"magic_projectile",name:"投射",icon:"snowball",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"projectile",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_projectile"
data modify storage test: asset.research.magic_aoe set value {id:"magic_aoe",name:"範囲",icon:"tnt",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"aoe",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_aoe"
data modify storage test: asset.research.magic_fire set value {id:"magic_fire",name:"火炎",icon:"fire_charge",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"fire",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_fire"
data modify storage test: asset.research.magic_water set value {id:"magic_water",name:"水流",icon:"water_bucket",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"water",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_water"
data modify storage test: asset.research.magic_wood set value {id:"magic_wood",name:"樹木",icon:"oak_sapling",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"wood",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_wood"
data modify storage test: asset.research.magic_metal set value {id:"magic_metal",name:"金属",icon:"iron_ingot",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"metal",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_metal"
data modify storage test: asset.research.magic_earth set value {id:"magic_earth",name:"大地",icon:"clay_ball",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"earth",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_earth"
data modify storage test: asset.research.magic_atk set value {id:"magic_atk",name:"威力上昇",icon:"redstone",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"atk",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk"
data modify storage test: asset.research.magic_atk_hp set value {id:"magic_atk_hp",name:"HP威力上昇",icon:"red_dye",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"atk_hp",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk_hp"
data modify storage test: asset.research.magic_atk_mp set value {id:"magic_atk_mp",name:"MP威力上昇",icon:"lapis_lazuli",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"atk_mp",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk_mp"
data modify storage test: asset.research.magic_atk_def set value {id:"magic_atk_def",name:"防御威力上昇",icon:"iron_nugget",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"atk_def",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk_def"
data modify storage test: asset.research.magic_gravity set value {id:"magic_gravity",name:"重力",icon:"feather",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"gravity",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_gravity"
data modify storage test: asset.research.magic_heal set value {id:"magic_heal",name:"回復",icon:"ghast_tear",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"heal",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_heal"
data modify storage test: asset.research.magic_shield set value {id:"magic_shield",name:"シールド",icon:"shield",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"shield",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_shield"
data modify storage test: asset.research.magic_revive set value {id:"magic_revive",name:"蘇生",icon:"totem_of_undying",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"revive",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_revive"
data modify storage test: asset.research.magic_range set value {id:"magic_range",name:"範囲拡大",icon:"ender_pearl",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"range",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_range"
data modify storage test: asset.research.magic_atk_up set value {id:"magic_atk_up",name:"攻撃力上昇",icon:"blaze_rod",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"atk_up",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_atk_up"
data modify storage test: asset.research.magic_poison set value {id:"magic_poison",name:"毒",icon:"spider_eye",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"poison",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_poison"
data modify storage test: asset.research.magic_speed_up set value {id:"magic_speed_up",name:"加速",icon:"sugar",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"speed_up",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_speed_up"
data modify storage test: asset.research.magic_jump_up set value {id:"magic_jump_up",name:"跳躍",icon:"rabbit_foot",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"jump_up",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_jump_up"
data modify storage test: asset.research.magic_dash set value {id:"magic_dash",name:"ダッシュ",icon:"phantom_membrane",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"dash",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_dash"
data modify storage test: asset.research.earth_crop set value {id:"earth_crop",name:"土の作物",icon:"melon_seeds",cost:1,pre:[],scans:["herb"],knowledge:[{el:"wood",label:"木",n:3}],unlock:[{kind:"crop",id:"earth_crop",path:"unlock.crop"}],desc:"土の作物の種を植えられるようになる"}
data modify storage test: asset.research_ids append value "earth_crop"
data modify storage test: asset.research.water_crop set value {id:"water_crop",name:"水の作物",icon:"pumpkin_seeds",cost:1,pre:["earth_crop"],scans:[],knowledge:[{el:"water",label:"水",n:1},{el:"wood",label:"木",n:3}],unlock:[{kind:"crop",id:"water_crop",path:"unlock.crop"}]}
data modify storage test: asset.research_ids append value "water_crop"
data modify storage test: asset.research.crusher set value {id:"crusher",name:"粉砕機",icon:"lodestone",cost:1,pre:[],scans:["goblin","iron_ore"],knowledge:[{el:"metal",label:"金",n:3}],unlock:[{kind:"machine",id:"crusher",path:"unlock.machine"},{kind:"recipe",id:"crusher_egg",path:"unlock.recipe"}],desc:"粉砕機を置けるようになる"}
data modify storage test: asset.research_ids append value "crusher"
data modify storage test: asset.research.smelter set value {id:"smelter",name:"精錬炉",icon:"waxed_chiseled_copper",cost:2,pre:["crusher"],scans:["bone"],knowledge:[{el:"metal",label:"金",n:3},{el:"physics",label:"物理",n:3}],unlock:[{kind:"machine",id:"smelter",path:"unlock.machine"},{kind:"recipe",id:"smelter_egg",path:"unlock.recipe"},{kind:"recipe",id:"casing_iron",path:"unlock.recipe"}]}
data modify storage test: asset.research_ids append value "smelter"
data modify storage test: asset.research.magic_place set value {id:"magic_place",name:"設置",icon:"lodestone",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"place",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_place"
data modify storage test: asset.research.magic_on_land set value {id:"magic_on_land",name:"着弾で",icon:"arrow",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"on_land",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_on_land"
data modify storage test: asset.research.magic_on_recast set value {id:"magic_on_recast",name:"再使用で",icon:"lever",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"on_recast",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_on_recast"
data modify storage test: asset.research.magic_on_touch set value {id:"magic_on_touch",name:"接触で",icon:"tripwire_hook",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"on_touch",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_on_touch"
data modify storage test: asset.research.magic_on_timer set value {id:"magic_on_timer",name:"時間で",icon:"clock",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"on_timer",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_on_timer"
data modify storage test: asset.research.magic_blast set value {id:"magic_blast",name:"爆風",icon:"wind_charge",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"blast",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_blast"
data modify storage test: asset.research.magic_continuous set value {id:"magic_continuous",name:"継続",icon:"soul_lantern",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"continuous",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_continuous"
data modify storage test: asset.research.magic_homing set value {id:"magic_homing",name:"追尾",icon:"ender_eye",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"homing",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_homing"
data modify storage test: asset.research.magic_periodic set value {id:"magic_periodic",name:"一定間隔",icon:"repeater",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"periodic",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_periodic"
data modify storage test: asset.research.archmage_study set value {id:"archmage_study",name:"大魔導の研究",icon:"amethyst_shard",cost:2,pre:["magic_projectile"],scans:[],knowledge:[{el:"water",label:"水",n:5},{el:"fire",label:"火",n:5}],unlock:[],desc:"大魔導士になれるようになる"}
data modify storage test: asset.research_ids append value "archmage_study"
data modify storage test: asset.research.blood_study set value {id:"blood_study",name:"血の魔術の研究",icon:"nether_wart",cost:2,pre:["magic_heal"],scans:["goblin"],knowledge:[{el:"wood",label:"木",n:5},{el:"physics",label:"物理",n:5}],unlock:[],desc:"血魔術師になれるようになる"}
data modify storage test: asset.research_ids append value "blood_study"
data modify storage test: asset.research.magic_arc set value {id:"magic_arc",name:"連鎖",icon:"lightning_rod",cost:1,pre:[],scans:[],knowledge:[],unlock:[{kind:"magic",id:"arc",path:"magic.known"}]}
data modify storage test: asset.research_ids append value "magic_arc"
