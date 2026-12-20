
execute at @s unless entity @n[distance=..10,type=text_display,tag=sloths_display,tag=!sloths_display.locked] run return run tellraw @s [{"text":"[","color":"white"},{"text":"!","color":"green"},{"text":"] ","color":"white"},{"text":"No Text Display Entity found within 10 blocks!","color":"red"}]

execute at @s unless items entity @s weapon.offhand minecraft:writable_book run return run tellraw @s [{"text":"[","color":"white"},{"text":"!","color":"green"},{"text":"] ","color":"white"},{"text":"You must be holding a book and quill in your offhand to perform this action!","color":"red"}]

#data modify storage slothsdisplayeditor:temp text_append_text set from entity @s equipment.offhand.components."minecraft:writable_book_content".pages[0].raw
#data modify storage slothsdisplayeditor:temp text_append set from entity @n[tag=sloths_display,type=text_display,tag=!sloths_display.locked,distance=..10] text
#data modify storage slothsdisplayeditor:temp text_append_combine set from storage slothsdisplayeditor:temp text_append
#data modify storage slothsdisplayeditor:temp text_append_combine append from storage slothsdisplayeditor:temp text_append_text

#execute at @s run data modify entity @n[type=minecraft:text_display,tag=sloths_display,tag=!sloths_display.locked,distance=..10] text append string storage slothsdisplayeditor:temp text_append_combine

#function slothsdisplayeditor:display/text_append_macro with storage slothsdisplayeditor:temp



#data modify storage slothsdisplayeditor:temp text_append_text set from entity @s Inventory[{Slot:-106b}].components."minecraft:writable_book_content".pages[0].raw

#data modify storage slothsdisplayeditor:temp text_combine set value []
#execute at @s run data modify storage slothsdisplayeditor:temp text_combine append from entity @n[type=text_display,tag=sloths_display,tag=!sloths_display.locked,distance=..10] text
#data modify storage slothsdisplayeditor:temp text_combine append from storage slothsdisplayeditor:temp text_append_text

#execute at @s run data modify entity @n[type=text_display,tag=sloths_display,tag=!sloths_display.locked,distance=..10] text set from storage slothsdisplayeditor:temp text_combine

data remove storage slothsdisplayeditor:temp text_append_text
data modify storage slothsdisplayeditor:temp text_append_text set from entity @s Inventory[{Slot:-106b}].components."minecraft:writable_book_content".pages[0].raw
execute unless data storage slothsdisplayeditor:temp text_append_text run return run tellraw @s [{"text":"[","color":"white"},{"text":"!","color":"green"},{"text":"] ","color":"white"},{"text":"Page 1 of the book and quill is empty!","color":"red"}]

execute at @s run data modify storage slothsdisplayeditor:temp text_append_old set from entity @n[type=text_display,tag=sloths_display,tag=!sloths_display.locked,distance=..10] text
execute at @s run data modify entity @n[type=text_display,tag=sloths_display,tag=!sloths_display.locked,distance=..10] text set value '[{"nbt":"text_append_old","storage":"slothsdisplayeditor:temp","interpret":true},{"nbt":"text_append_text","storage":"slothsdisplayeditor:temp","interpret":false}]'


tellraw @s [{"text":"[","color":"white"},{"text":"!","color":"green"},{"text":"] ","color":"white"},{"text":"Text Display text updated!","color":"green"}]
