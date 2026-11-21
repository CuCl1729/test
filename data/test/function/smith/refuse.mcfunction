#> test:smith/refuse
# @macro msg: 断る理由。近くの人に出す(作業域は呼び出し元が片付ける)
$tellraw @p[distance=..6] {text:"$(msg)",color:"red"}
