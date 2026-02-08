if SERVER then
    AddCSLuaFile()
end

-- Das hier registriert das Item im Shop-System von TTT2
EQUIPMENT.id = "weapon_ttt2_fuenfeuro" -- Gleiche ID wie die Waffe
EQUIPMENT.name = "5 Euro Deagle"
EQUIPMENT.desc = "Server, Server, Server - 5 Euro, 5 Euro, 5 Euro"
EQUIPMENT.type = "item_weapon"
EQUIPMENT.weapon = "weapon_ttt2_fuenfeuro" -- Verknüpfung zur Waffendatei

EQUIPMENT.cost = 1
EQUIPMENT.loadout = false -- Auf true setzen, wenn man sie automatisch spawnen soll
EQUIPMENT.material = "vgui/ttt/icon_deagle"

-- Rollen-Zuweisung
EQUIPMENT.allowed_roles = {TRAITOR, DETECTIVE, JACKAL}

-- TTT2 Shop-Kategorie
EQUIPMENT.Category = "Shop"