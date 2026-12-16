data remove storage cc3:temp area_title
$data modify storage cc3:temp area_title \
  set from storage cc3:rodata area_titles.$(area_id)
execute unless data storage cc3:temp area_title run return fail

title @s times .5s 3.5s 1s
title @s subtitle {storage: "cc3:temp", nbt: "area_title.subtitle", interpret: true}
title @s title { \
  translate: "fmt.cc3.area_title", \
  with: [ \
    {storage: "cc3:temp", nbt: "area_title.title", interpret: true}, \
    {storage: "cc3:temp", nbt: "area_title.title", interpret: true, bold: true}, \
  ] \
}
playsound cc3:ui.area_title ui @s
