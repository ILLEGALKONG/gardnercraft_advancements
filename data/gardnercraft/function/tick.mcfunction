# Runs every tick from #minecraft:tick.

# Forest challenge timers are tick-based (speedrun, night, naked, etc.),
# so this pass has to run every tick.
execute as @a run function gardnercraft:track/trees_wood_forest_challenges

# Inventory metrics are also refreshed by the inventory_changed tracker
# advancements. This fallback pass runs once per second so items that were
# already in an inventory are picked up without scanning every player's
# inventory on every single tick.
scoreboard players add #gc_tick_timer gc_timers 1
execute if score #gc_tick_timer gc_timers matches 20.. run function gardnercraft:track/refresh_players
execute if score #gc_tick_timer gc_timers matches 20.. run scoreboard players set #gc_tick_timer gc_timers 0
