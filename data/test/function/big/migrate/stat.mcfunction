#> test:big/migrate/stat
# @input
#   macro {s}
#       能力値の名前。その合計と、合計に入る取り分の古い得点を移す
# @within function test:big/migrate/

$function test:big/migrate/one {n:"test.status.$(s)"}
$function test:big/migrate/one {n:"test.status.base.$(s)"}
$function test:big/migrate/one {n:"test.status.gear.$(s)"}
$function test:big/migrate/one {n:"test.buff.$(s)"}
$function test:big/migrate/one {n:"test.buff.flat.$(s)"}
$function test:big/migrate/one {n:"test.job_bonus.$(s)"}
$function test:big/migrate/one {n:"test.level_bonus.$(s)"}
$function test:big/migrate/one {n:"test.equip.$(s)_add"}
