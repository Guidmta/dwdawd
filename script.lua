-- Tároljuk, hogy kinek van rajt sisakja
local helmetTable = {}

-- Sisak fel/le vétel parancs
function toggleHelmet(player)
    -- Ellenőrizzük, hogy életben van-e a játékos
    if isPedDead(player) then return end

    if helmetTable[player] then
        -- HA VAN RAJTA SISAK: Levesszük
        if isElement(helmetTable[player]) then
            destroyElement(helmetTable[player])
        end
        helmetTable[player] = nil
        outputChatBox("#00FF00[Sisak]: #FFFFFFLevetted a sisakodat.", player, 255, 255, 255, true)
    else
        -- HA NINCS RAJTA SISAK: Felvesszük
        local x, y, z = getElementPosition(player)
        
        -- Objektum létrehozása (1237-es modell egy példa sisak, cserélheted másikra)
        local helmetObj = createObject(1237, x, y, z)
        
        -- Objektum csatolása a játékos fejéhez
        attachElements(helmetObj, player, 0, 0.05, 0.6, 0, 0, 0)
        
        helmetTable[player] = helmetObj
        outputChatBox("#00FF00[Sisak]: #FFFFFFFelvetted a sisakodat.", player, 255, 255, 255, true)
    end
end
addCommandHandler("sisak", toggleHelmet)

-- Ha a játékos kilép, töröljük a sisakot, hogy ne maradjon a levegőben
addEventHandler("onPlayerQuit", root, function()
    if helmetTable[source] then
        if isElement(helmetTable[source]) then
            destroyElement(helmetTable[source])
        end
        helmetTable[source] = nil
    end
end)

-- Ha a játékos meghal, szintén töröljük
addEventHandler("onPlayerWasted", root, function()
    if helmetTable[source] then
        if isElement(helmetTable[source]) then
            destroyElement(helmetTable[source])
        end
        helmetTable[source] = nil
        outputChatBox("#FF0000[Sisak]: #FFFFFFA sisakod leesett és eltört a halálod miatt.", source, 255, 255, 255, true)
    end
end)