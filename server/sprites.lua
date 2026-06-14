-- Server sprites handler for blips_creator

local spritesData = {}

local function loadSprites()
    print("^2[Blips Creator]^7 Loading sprites data...")
    
    spritesData = {
        [1] = { image = "icon_generic.png", position = true, gameBuild = 1 },
        [2] = { image = "icon_property.png", position = true, gameBuild = 1 },
        [3] = { image = "icon_flag.png", position = true, gameBuild = 1 },
    }
    
    return spritesData
end

local function getSpriteData()
    if not spritesData or #spritesData == 0 then
        return loadSprites()
    end
    return spritesData
end

-- Export functions
exports('loadSprites', loadSprites)
exports('getSpriteData', getSpriteData)

-- Load sprites on server start
loadSprites()
print("^2[Blips Creator]^7 Sprites loaded successfully")
