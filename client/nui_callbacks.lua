local L0_1, L1_1, L2_1
L0_1 = RegisterNUICallback
L1_1 = "close"
function L2_1()
  local L0_2, L1_2
  L0_2 = exit
  L0_2()
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "focus"
function L2_1()
  local L0_2, L1_2
  L0_2 = focus
  L0_2()
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "create-blip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.isGlobal
  L3_2 = exit
  L3_2()
  if L2_2 then
    L3_2 = createGlobalBlip
    L4_2 = A1_2
    L3_2(L4_2)
  else
    L3_2 = createBlip
    L4_2 = A1_2
    L3_2(L4_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "create-blip-from-coords"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.x
  L3_2 = A0_2.y
  L4_2 = A0_2.z
  L5_2 = A0_2.isGlobal
  if L5_2 then
    L6_2 = createGlobalBlipFromCoords
    L7_2 = L2_2
    L8_2 = L3_2
    L9_2 = L4_2
    L10_2 = A1_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  else
    L6_2 = createBlipFromCoords
    L7_2 = L2_2
    L8_2 = L3_2
    L9_2 = L4_2
    L10_2 = A1_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "duplicate-blip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = exit
  L2_2()
  L2_2 = A0_2.blipIdToDuplicate
  L3_2 = placeBlip
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = duplicateBlip
    L3_3 = A0_2.blipIdToDuplicate
    L4_3 = A1_3.x
    L5_3 = A1_3.y
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = RemoveBlip
    L3_3 = A0_3
    L2_3(L3_3)
    L2_3 = Citizen
    L2_3 = L2_3.Wait
    L3_3 = 1000
    L2_3(L3_3)
    L2_3 = A1_2
    L3_3 = true
    L2_3(L3_3)
  end
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "duplicate-blip-from-coords"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.x
  L3_2 = A0_2.y
  L4_2 = A0_2.blipIdToDuplicate
  L5_2 = duplicateBlip
  L6_2 = A0_2.blipIdToDuplicate
  L7_2 = L2_2
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = Citizen
  L5_2 = L5_2.Wait
  L6_2 = 1000
  L5_2(L6_2)
  L5_2 = A1_2
  L6_2 = true
  L5_2(L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "get-saved-blips"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = playerBlips
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = tostring
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L2_2[L9_2] = L8_2
  end
  L3_2 = A1_2
  L4_2 = json
  L4_2 = L4_2.encode
  L5_2 = L2_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "save-blip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.blipId
  L3_2 = saveBlip
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "save-global-blip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.globalId
  L4_2 = saveGlobalBlip
  L5_2 = L2_2
  L6_2 = L3_2
  L7_2 = A1_2
  L4_2(L5_2, L6_2, L7_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-name"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.blipName
  L4_2 = setCustomBlipName
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-scale"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.blipScale
  L4_2 = setCustomBlipScale
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-alpha"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.blipAlpha
  L4_2 = setCustomBlipAlpha
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-color"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.blipColor
  L4_2 = setCustomBlipColor
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-sprite"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.blipSprite
  L4_2 = setCustomBlipSprite
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-tick"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.blipTick
  L4_2 = setCustomBlipTick
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-outline"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.blipOutline
  L4_2 = setCustomBlipOutline
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-display"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.blipDisplay
  L4_2 = setCustomBlipDisplay
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "delete-blip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.blipId
  L3_2 = deleteBlip
  L4_2 = L2_2
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "delete-global-blip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.blipId
  L3_2 = A0_2.globalId
  L4_2 = deleteBlip
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = TriggerServerEvent
  L5_2 = "blips_creator:deleteGlobalBlip"
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "share-blip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.playerId
  L3_2 = A0_2.blipId
  L4_2 = shareBlipToPlayerId
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "hide-blip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = tonumber
  L3_2 = A0_2.blipId
  L2_2 = L2_2(L3_2)
  L3_2 = hideBlip
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "show-blip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = tonumber
  L3_2 = A0_2.blipId
  L2_2 = L2_2(L3_2)
  L3_2 = showBlip
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-type"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = tonumber
  L3_2 = A0_2.blipId
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.blipType
  L4_2 = setCustomBlipType
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2
  L5_2 = true
  L4_2(L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-height"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = tonumber
  L3_2 = A0_2.blipId
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.blipHeight
  L4_2 = setCustomBlipHeight
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2
  L5_2 = true
  L4_2(L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "edit-blip-width"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = tonumber
  L3_2 = A0_2.blipId
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.blipWidth
  L4_2 = setCustomBlipWidth
  L5_2 = L2_2
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2
  L5_2 = true
  L4_2(L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "askForNotAllowedMenu"
function L2_1()
  local L0_2, L1_2
  L0_2 = TriggerServerEvent
  L1_2 = "blips_creator:askForNotAllowedMenu"
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
