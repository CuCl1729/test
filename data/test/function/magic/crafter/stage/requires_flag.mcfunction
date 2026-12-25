#> test:magic/crafter/stage/requires_flag
# @input
#   macro {t}
#       効果が前提とするタイプid
# @within function test:magic/crafter/stage/requires
$execute unless data storage test: magic.loot.status.type_flags{$(t):1b} run function test:magic/crafter/stage/bad {why:"不正な組み合わせです",add:1}
