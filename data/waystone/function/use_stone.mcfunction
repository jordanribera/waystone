
# dimension gating
# execute if dimension minecraft:overworld run say "you are in the overworld"
# execute if dimension minecraft:the_nether run say "you are in the nether"
# execute if dimension minecraft:the_end run say "you are in the end"

# stage coordinates
execute store result score @s targetX run data get entity @s SelectedItem.components.minecraft:lodestone_tracker.target.pos[0]
execute store result score @s targetY run data get entity @s SelectedItem.components.minecraft:lodestone_tracker.target.pos[1]
# add one to Y axis so we land on top
scoreboard players add @s targetY 1
execute store result score @s targetZ run data get entity @s SelectedItem.components.minecraft:lodestone_tracker.target.pos[2]

# create cursor
execute at @s run summon armor_stand ~ ~ ~ {Tags:["waystone_cursor"], data: {}}
execute at @s store result entity @n[tag=waystone_cursor] data.target.X int 1 run scoreboard players get @s targetX
execute at @s store result entity @n[tag=waystone_cursor] data.target.Y int 1 run scoreboard players get @s targetY
execute at @s store result entity @n[tag=waystone_cursor] data.target.Z int 1 run scoreboard players get @s targetZ

# teleport
function waystone:teleport with entity @n[tag=waystone_cursor] data.target

# destroy cursors
kill @e[type=minecraft:armor_stand, tag=waystone_cursor]

# set cooldown
tag @s add waystone_cooling
schedule function waystone:cooldown 2s append