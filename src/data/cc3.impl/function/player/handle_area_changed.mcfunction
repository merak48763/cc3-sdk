execute store result score @s cc3.last_area_id \
  store result storage cc3:macro area_changed.area_id int 1 \
  run compute default integer cc3.impl:player/area_id
function cc3.impl:player/handle_area_changed/show_title with storage cc3:macro area_changed

advancement revoke @s only cc3.impl:area_changed
