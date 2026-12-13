# One full inventory/advancement refresh per second for every online player.
# Called from gardnercraft:tick.
execute as @a run function gardnercraft:track/player_tick
