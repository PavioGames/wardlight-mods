-- Classic Coletor: the Coletores walk as they first did. The game keeps
-- that old walk and turns it on by this setting (game/scripts.c); the rest
-- of the night (the mist, the hunt, the grab) is the same.

function on_start()
    blocks.set("coletor_classic", 1)
end
