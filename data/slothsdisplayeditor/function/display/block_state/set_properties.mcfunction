
data modify storage slothsdisplayeditor:temp block_state set value {id:"",properties:{}}
data modify storage slothsdisplayeditor:temp block_state.Name set string entity @n[tag=sloths_display,tag=!sloths_display.locked,distance=..10,type=block_display] block_state
data modify storage slothsdisplayeditor:temp block_state.Name set from entity @n[tag=sloths_display,tag=!sloths_display.locked,distance=..10,type=block_display] block_state.Name
data modify storage slothsdisplayeditor:temp block_state.Properties set from entity @n[tag=sloths_display,tag=!sloths_display.locked,distance=..10,type=block_display] block_state.Properties
data modify storage slothsdisplayeditor:temp block_state.Properties merge from storage slothsdisplayeditor:temp properties
data modify entity @n[tag=sloths_display,tag=!sloths_display.locked,distance=..10,type=block_display] block_state set from storage slothsdisplayeditor:temp block_state
