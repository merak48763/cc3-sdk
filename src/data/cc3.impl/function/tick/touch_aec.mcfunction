tag @s add cc3.touched

# no invisibility from creeper -> return
execute unless predicate cc3.impl:aec/has_inf_invis run return 1

# remove invisibility
data remove entity @s potion_contents.custom_effects[{id: "minecraft:invisibility", duration: -1, show_particles: false}]
# delete aec if no more effects left
kill @s[predicate=!cc3.impl:aec/has_any_effect]
