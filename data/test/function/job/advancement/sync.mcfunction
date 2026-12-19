#> test:job/advancement/sync
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 職業ツリーの見た目(アドバンスメント)を、今の解放・習得フラグに合わせて付与・剥奪するだけ(SP/MP・canonicalな状態は変えない)
# @context 同期するプレイヤー
# @within
#   function test:init/**
#   function test:job/**
#   function test:load
#   function test:tick

function #oh_my_dat:please

# 職業「warrior」
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.warrior run advancement grant @s only test:job_tree/warrior/root
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.warrior run advancement revoke @s only test:job_tree/warrior/root
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.warrior.skills{cleave:1b} run advancement grant @s only test:job_tree/warrior/skills/cleave
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.warrior.skills{cleave:1b} run advancement revoke @s only test:job_tree/warrior/skills/cleave
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.warrior.skills{iron_wall:1b} run advancement grant @s only test:job_tree/warrior/skills/iron_wall
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.warrior.skills{iron_wall:1b} run advancement revoke @s only test:job_tree/warrior/skills/iron_wall
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.warrior.skills{might:1b} run advancement grant @s only test:job_tree/warrior/skills/might
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.warrior.skills{might:1b} run advancement revoke @s only test:job_tree/warrior/skills/might
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.warrior.skills{endurance:1b} run advancement grant @s only test:job_tree/warrior/skills/endurance
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.warrior.skills{endurance:1b} run advancement revoke @s only test:job_tree/warrior/skills/endurance
advancement grant @s only test:job_tree/warrior/visibility/iron_wall
advancement grant @s only test:job_tree/warrior/visibility/endurance
# 職業「paladin」
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.paladin run advancement grant @s only test:job_tree/paladin/root
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.paladin run advancement revoke @s only test:job_tree/paladin/root
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{smite:1b} run advancement grant @s only test:job_tree/paladin/skills/smite
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{smite:1b} run advancement revoke @s only test:job_tree/paladin/skills/smite
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{blessing:1b} run advancement grant @s only test:job_tree/paladin/skills/blessing
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{blessing:1b} run advancement revoke @s only test:job_tree/paladin/skills/blessing
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{resurrection:1b} run advancement grant @s only test:job_tree/paladin/skills/resurrection
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{resurrection:1b} run advancement revoke @s only test:job_tree/paladin/skills/resurrection
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{vigor:1b} run advancement grant @s only test:job_tree/paladin/skills/vigor
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{vigor:1b} run advancement revoke @s only test:job_tree/paladin/skills/vigor
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{aegis:1b} run advancement grant @s only test:job_tree/paladin/skills/aegis
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{aegis:1b} run advancement revoke @s only test:job_tree/paladin/skills/aegis
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{guardian:1b} run advancement grant @s only test:job_tree/paladin/skills/guardian
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.paladin.skills{guardian:1b} run advancement revoke @s only test:job_tree/paladin/skills/guardian
advancement grant @s only test:job_tree/paladin/visibility/resurrection
advancement grant @s only test:job_tree/paladin/visibility/vigor
advancement grant @s only test:job_tree/paladin/visibility/guardian
# 職業「mage」
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.mage run advancement grant @s only test:job_tree/mage/root
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.mage run advancement revoke @s only test:job_tree/mage/root
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.mage.skills{mana:1b} run advancement grant @s only test:job_tree/mage/skills/mana
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.mage.skills{mana:1b} run advancement revoke @s only test:job_tree/mage/skills/mana
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.mage.skills{wellspring:1b} run advancement grant @s only test:job_tree/mage/skills/wellspring
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.mage.skills{wellspring:1b} run advancement revoke @s only test:job_tree/mage/skills/wellspring
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.mage.skills{poise:1b} run advancement grant @s only test:job_tree/mage/skills/poise
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.mage.skills{poise:1b} run advancement revoke @s only test:job_tree/mage/skills/poise
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.mage.skills{cooldown:1b} run advancement grant @s only test:job_tree/mage/skills/cooldown
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.mage.skills{cooldown:1b} run advancement revoke @s only test:job_tree/mage/skills/cooldown
advancement grant @s only test:job_tree/mage/visibility/poise
advancement grant @s only test:job_tree/mage/visibility/cooldown
# 職業「archmage」
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.archmage run advancement grant @s only test:job_tree/archmage/root
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.archmage run advancement revoke @s only test:job_tree/archmage/root
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.archmage.skills{wisdom:1b} run advancement grant @s only test:job_tree/archmage/skills/wisdom
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.archmage.skills{wisdom:1b} run advancement revoke @s only test:job_tree/archmage/skills/wisdom
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.archmage.skills{split:1b} run advancement grant @s only test:job_tree/archmage/skills/split
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.archmage.skills{split:1b} run advancement revoke @s only test:job_tree/archmage/skills/split
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.archmage.skills{barrier:1b} run advancement grant @s only test:job_tree/archmage/skills/barrier
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.archmage.skills{barrier:1b} run advancement revoke @s only test:job_tree/archmage/skills/barrier
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.archmage.skills{mastery:1b} run advancement grant @s only test:job_tree/archmage/skills/mastery
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.archmage.skills{mastery:1b} run advancement revoke @s only test:job_tree/archmage/skills/mastery
advancement grant @s only test:job_tree/archmage/visibility/barrier
advancement grant @s only test:job_tree/archmage/visibility/mastery
# 職業「blood_mage」
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.blood_mage run advancement grant @s only test:job_tree/blood_mage/root
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.blood_mage run advancement revoke @s only test:job_tree/blood_mage/root
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.blood_mage.skills{blood_pact:1b} run advancement grant @s only test:job_tree/blood_mage/skills/blood_pact
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.blood_mage.skills{blood_pact:1b} run advancement revoke @s only test:job_tree/blood_mage/skills/blood_pact
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.blood_mage.skills{vitality:1b} run advancement grant @s only test:job_tree/blood_mage/skills/vitality
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.blood_mage.skills{vitality:1b} run advancement revoke @s only test:job_tree/blood_mage/skills/vitality
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.blood_mage.skills{circulation:1b} run advancement grant @s only test:job_tree/blood_mage/skills/circulation
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.blood_mage.skills{circulation:1b} run advancement revoke @s only test:job_tree/blood_mage/skills/circulation
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.blood_mage.skills{war_blood:1b} run advancement grant @s only test:job_tree/blood_mage/skills/war_blood
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.blood_mage.skills{war_blood:1b} run advancement revoke @s only test:job_tree/blood_mage/skills/war_blood
advancement grant @s only test:job_tree/blood_mage/visibility/circulation
advancement grant @s only test:job_tree/blood_mage/visibility/war_blood
# 職業「berserker」
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.berserker run advancement grant @s only test:job_tree/berserker/root
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.berserker run advancement revoke @s only test:job_tree/berserker/root
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.berserker.skills{reckless:1b} run advancement grant @s only test:job_tree/berserker/skills/reckless
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.berserker.skills{reckless:1b} run advancement revoke @s only test:job_tree/berserker/skills/reckless
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.berserker.skills{fury:1b} run advancement grant @s only test:job_tree/berserker/skills/fury
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.berserker.skills{fury:1b} run advancement revoke @s only test:job_tree/berserker/skills/fury
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.berserker.skills{bloodlust:1b} run advancement grant @s only test:job_tree/berserker/skills/bloodlust
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.berserker.skills{bloodlust:1b} run advancement revoke @s only test:job_tree/berserker/skills/bloodlust
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.berserker.skills{rampage:1b} run advancement grant @s only test:job_tree/berserker/skills/rampage
execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.berserker.skills{rampage:1b} run advancement revoke @s only test:job_tree/berserker/skills/rampage
advancement grant @s only test:job_tree/berserker/visibility/bloodlust
advancement grant @s only test:job_tree/berserker/visibility/rampage
