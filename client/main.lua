local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = false
L1_1 = false
L2_1 = {}
playerBlips = L2_1
L2_1 = GetCurrentResourceName
L2_1 = L2_1()
L3_1 = ":hidden_blips:"
L4_1 = GetCurrentServerEndpoint
L4_1 = L4_1()
L2_1 = L2_1 .. L3_1 .. L4_1
L3_1 = json
L3_1 = L3_1.decode
L4_1 = GetResourceKvpString
L5_1 = L2_1
L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1)
if not L3_1 then
  L3_1 = {}
end
L4_1 = nil
L5_1 = false
L6_1 = false
L7_1 = false
function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = TriggerServerEvent
  L2_2 = "blips_creator:saveBlip"
  L3_2 = A0_2
  L4_2 = playerBlips
  L4_2 = L4_2[A0_2]
  L1_2(L2_2, L3_2, L4_2)
end
saveBlip = L8_1
function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = playerBlips
  L1_2 = L1_2[A0_2]
  L1_2 = L1_2.blip
  L2_2 = SetBlipAlpha
  L3_2 = L1_2
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = SetBlipDisplay
  L3_2 = L1_2
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L2_2 = SetBlipHiddenOnLegend
  L3_2 = L1_2
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = playerBlips
  L2_2 = L2_2[A0_2]
  L2_2.isHidden = true
  L2_2 = L3_1
  L2_2[A0_2] = true
  L2_2 = SetResourceKvp
  L3_2 = L2_1
  L4_2 = json
  L4_2 = L4_2.encode
  L5_2 = L3_1
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end
hideBlip = L8_1
function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = playerBlips
  L1_2 = L1_2[A0_2]
  L1_2 = L1_2.blip
  L2_2 = SetBlipAlpha
  L3_2 = L1_2
  L4_2 = playerBlips
  L4_2 = L4_2[A0_2]
  L4_2 = L4_2.alpha
  L2_2(L3_2, L4_2)
  L2_2 = SetBlipDisplay
  L3_2 = L1_2
  L4_2 = playerBlips
  L4_2 = L4_2[A0_2]
  L4_2 = L4_2.display
  L2_2(L3_2, L4_2)
  L2_2 = SetBlipHiddenOnLegend
  L3_2 = L1_2
  L4_2 = false
  L2_2(L3_2, L4_2)
  L2_2 = playerBlips
  L2_2 = L2_2[A0_2]
  L2_2.isHidden = false
  L2_2 = L3_1
  L2_2[A0_2] = false
  L2_2 = SetResourceKvp
  L3_2 = L2_1
  L4_2 = json
  L4_2 = L4_2.encode
  L5_2 = L3_1
  L4_2, L5_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2)
end
showBlip = L8_1
function L8_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = GetFirstBlipInfoId
  L1_2 = 8
  L0_2 = L0_2(L1_2)
  L1_2 = GetBlipCoords
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = AddBlipForCoord
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = SetWaypointOff
  L3_2()
  return L2_2
end
function L9_1()
  local L0_2, L1_2, L2_2
  L0_2 = L5_1
  L0_2 = L6_1
  if not L0_2 and L0_2 then
    L0_2 = true
    L5_1 = L0_2
    L0_2 = SendNUIMessage
    L1_2 = {}
    L1_2.action = "activateAdmin"
    L0_2(L1_2)
  end
  L0_2 = L7_1
  if not L0_2 then
    L0_2 = true
    L7_1 = L0_2
    L0_2 = SendNUIMessage
    L1_2 = {}
    L1_2.action = "setGameBuild"
    L2_2 = GetGameBuildNumber
    L2_2 = L2_2()
    L1_2.gameBuild = L2_2
    L0_2(L1_2)
  end
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.action = "openBlipsMenu"
  L0_2(L1_2)
  L0_2 = SetNuiFocus
  L1_2 = true
  L2_2 = true
  L0_2(L1_2, L2_2)
end
L10_1 = RegisterNetEvent
L11_1 = "blips_creator:openBlipsMenu"
L12_1 = L9_1
L10_1(L11_1, L12_1)
function L10_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.action = "mapActive"
  L0_2(L1_2)
  L0_2 = GetPauseMenuSelection
  L0_2, L1_2 = L0_2()
  L2_2 = IsPauseMenuActive
  L2_2 = L2_2()
  while L2_2 and -1 ~= L1_2 do
    L2_2 = Citizen
    L2_2 = L2_2.Wait
    L3_2 = 0
    L2_2(L3_2)
    L2_2 = IsControlJustReleased
    L3_2 = 2
    L4_2 = 203
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = L9_1
      L2_2()
    end
    L2_2 = GetPauseMenuSelection
    L2_2, L3_2 = L2_2()
    L1_2 = L3_2
    L0_2 = L2_2
  end
  L2_2 = SendNUIMessage
  L3_2 = {}
  L3_2.action = "mapClosed"
  L2_2(L3_2)
end
L11_1 = Citizen
L11_1 = L11_1.CreateThread
function L12_1()
  local L0_2, L1_2, L2_2
  while true do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 800
    L0_2(L1_2)
    L0_2 = config
    L0_2 = L0_2.adminsOnly
    L0_2 = L6_1
    if not L0_2 or L0_2 then
      L0_2 = GetPauseMenuSelection
      L0_2, L1_2 = L0_2()
      L2_2 = IsPauseMenuActive
      L2_2 = L2_2()
      if L2_2 and 0 == L0_2 and 0 == L1_2 then
        L2_2 = L10_1
        L2_2()
      end
    else
      L0_2 = Citizen
      L0_2 = L0_2.Wait
      L1_2 = 2000
      L0_2(L1_2)
    end
  end
end
L11_1(L12_1)
function L11_1()
  local L0_2, L1_2, L2_2
  L0_2 = SetNuiFocus
  L1_2 = false
  L2_2 = false
  L0_2(L1_2, L2_2)
end
exit = L11_1
function L11_1()
  local L0_2, L1_2, L2_2
  L0_2 = SetNuiFocus
  L1_2 = true
  L2_2 = true
  L0_2(L1_2, L2_2)
end
focus = L11_1
function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = nil
  L3_2 = A1_2.type
  if "coords" == L3_2 then
    L3_2 = AddBlipForCoord
    L4_2 = A1_2.x
    L4_2 = L4_2 + 0.0
    L5_2 = A1_2.y
    L5_2 = L5_2 + 0.0
    L6_2 = A1_2.z
    L6_2 = L6_2 + 0.0
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L3_2
  else
    L3_2 = A1_2.type
    if "area" == L3_2 then
      L3_2 = AddBlipForArea
      L4_2 = A1_2.x
      L4_2 = L4_2 + 0.0
      L5_2 = A1_2.y
      L5_2 = L5_2 + 0.0
      L6_2 = A1_2.z
      L6_2 = L6_2 + 0.0
      L7_2 = A1_2.width
      L7_2 = L7_2 + 0.0
      L8_2 = A1_2.height
      L8_2 = L8_2 + 0.0
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
      L2_2 = L3_2
    else
      L3_2 = A1_2.type
      if "radius" == L3_2 then
        L3_2 = AddBlipForRadius
        L4_2 = A1_2.x
        L4_2 = L4_2 + 0.0
        L5_2 = A1_2.y
        L5_2 = L5_2 + 0.0
        L6_2 = A1_2.z
        L6_2 = L6_2 + 0.0
        L7_2 = A1_2.scale
        L7_2 = L7_2 + 0.0
        L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
        L2_2 = L3_2
      end
    end
  end
  L3_2 = playerBlips
  L3_2 = L3_2[A0_2]
  L3_2.blip = L2_2
  L3_2 = SetBlipAlpha
  L4_2 = L2_2
  L5_2 = A1_2.alpha
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.type
  if "area" ~= L3_2 then
    L3_2 = SetBlipScale
    L4_2 = L2_2
    L5_2 = A1_2.scale
    L5_2 = L5_2 + 0.0
    L3_2(L4_2, L5_2)
  end
  L3_2 = A1_2.type
  if "coords" == L3_2 then
    L3_2 = SetBlipSprite
    L4_2 = L2_2
    L5_2 = A1_2.sprite
    L3_2(L4_2, L5_2)
    L3_2 = ShowTickOnBlip
    L4_2 = L2_2
    L5_2 = A1_2.ticked
    L5_2 = 1 == L5_2
    L3_2(L4_2, L5_2)
    L3_2 = ShowOutlineIndicatorOnBlip
    L4_2 = L2_2
    L5_2 = A1_2.outline
    L5_2 = 1 == L5_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = SetBlipColour
  L4_2 = L2_2
  L5_2 = A1_2.color
  L3_2(L4_2, L5_2)
  L3_2 = SetBlipDisplay
  L4_2 = L2_2
  L5_2 = A1_2.display
  L3_2(L4_2, L5_2)
  L3_2 = SetBlipAsShortRange
  L4_2 = L2_2
  L5_2 = true
  L3_2(L4_2, L5_2)
  L3_2 = AddTextEntry
  L4_2 = "blipname"
  L5_2 = A1_2.name
  L3_2(L4_2, L5_2)
  L3_2 = BeginTextCommandSetBlipName
  L4_2 = "blipname"
  L3_2(L4_2)
  L3_2 = EndTextCommandSetBlipName
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = L3_1
  L3_2 = L3_2[A0_2]
  if L3_2 then
    L3_2 = hideBlip
    L4_2 = A0_2
    L3_2(L4_2)
  end
end
function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = debugPrint
  L1_2 = "Adding all blips"
  L0_2(L1_2)
  L0_2 = pairs
  L1_2 = playerBlips
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = L11_1
    L7_2 = L4_2
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
end
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip name"
  L2_2(L3_2)
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  if A1_2 then
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.name = A1_2
    L2_2 = AddTextEntry
    L3_2 = "blipname"
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = BeginTextCommandSetBlipName
    L3_2 = "blipname"
    L2_2(L3_2)
    L2_2 = EndTextCommandSetBlipName
    L3_2 = playerBlips
    L3_2 = L3_2[A0_2]
    L3_2 = L3_2.blip
    L2_2(L3_2)
  end
end
setCustomBlipName = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip color"
  L2_2(L3_2)
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  L2_2 = tonumber
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A1_2 = L2_2
  if A1_2 then
    L2_2 = SetBlipColour
    L3_2 = playerBlips
    L3_2 = L3_2[A0_2]
    L3_2 = L3_2.blip
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.color = A1_2
  end
end
setCustomBlipColor = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip alpha"
  L2_2(L3_2)
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  L2_2 = tonumber
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A1_2 = L2_2
  if A1_2 then
    L2_2 = SetBlipAlpha
    L3_2 = playerBlips
    L3_2 = L3_2[A0_2]
    L3_2 = L3_2.blip
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.alpha = A1_2
  end
end
setCustomBlipAlpha = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip scale"
  L2_2(L3_2)
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  L2_2 = tonumber
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A1_2 = L2_2 + 0.0
  if A1_2 then
    L2_2 = SetBlipScale
    L3_2 = playerBlips
    L3_2 = L3_2[A0_2]
    L3_2 = L3_2.blip
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.scale = A1_2
  end
end
setCustomBlipScale = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip sprite"
  L2_2(L3_2)
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  L2_2 = tonumber
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A1_2 = L2_2
  if A1_2 then
    L2_2 = SetBlipSprite
    L3_2 = playerBlips
    L3_2 = L3_2[A0_2]
    L3_2 = L3_2.blip
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = setCustomBlipName
    L3_2 = A0_2
    L4_2 = playerBlips
    L4_2 = L4_2[A0_2]
    L4_2 = L4_2.name
    L2_2(L3_2, L4_2)
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.sprite = A1_2
  end
end
setCustomBlipSprite = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip tick"
  L2_2(L3_2)
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  L2_2 = ShowTickOnBlip
  L3_2 = playerBlips
  L3_2 = L3_2[A0_2]
  L3_2 = L3_2.blip
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = playerBlips
  L2_2 = L2_2[A0_2]
  L2_2.ticked = A1_2
end
setCustomBlipTick = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip outline"
  L2_2(L3_2)
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  L2_2 = ShowOutlineIndicatorOnBlip
  L3_2 = playerBlips
  L3_2 = L3_2[A0_2]
  L3_2 = L3_2.blip
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = playerBlips
  L2_2 = L2_2[A0_2]
  L2_2.outline = A1_2
end
setCustomBlipOutline = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip display"
  L2_2(L3_2)
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2 = L2_2
  if A1_2 then
    L2_2 = SetBlipDisplay
    L3_2 = playerBlips
    L3_2 = L3_2[A0_2]
    L3_2 = L3_2.blip
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.display = A1_2
  end
end
setCustomBlipDisplay = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip type"
  L2_2(L3_2)
  L2_2 = playerBlips
  L2_2 = L2_2[A0_2]
  L2_2.type = A1_2
  if "coords" == A1_2 then
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.scale = 1.0
  elseif "radius" == A1_2 then
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.scale = 20.0
  elseif "area" == A1_2 then
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.width = 20.0
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2.height = 20.0
  end
  L2_2 = DoesBlipExist
  L3_2 = playerBlips
  L3_2 = L3_2[A0_2]
  L3_2 = L3_2.blip
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = RemoveBlip
    L3_2 = playerBlips
    L3_2 = L3_2[A0_2]
    L3_2 = L3_2.blip
    L2_2(L3_2)
  end
  L2_2 = L11_1
  L3_2 = A0_2
  L4_2 = playerBlips
  L4_2 = L4_2[A0_2]
  L2_2(L3_2, L4_2)
end
setCustomBlipType = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip height"
  L2_2(L3_2)
  L2_2 = playerBlips
  L2_2 = L2_2[A0_2]
  L2_2.height = A1_2
  L2_2 = DoesBlipExist
  L3_2 = playerBlips
  L3_2 = L3_2[A0_2]
  L3_2 = L3_2.blip
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = RemoveBlip
    L3_2 = playerBlips
    L3_2 = L3_2[A0_2]
    L3_2 = L3_2.blip
    L2_2(L3_2)
  end
  L2_2 = L11_1
  L3_2 = A0_2
  L4_2 = playerBlips
  L4_2 = L4_2[A0_2]
  L2_2(L3_2, L4_2)
end
setCustomBlipHeight = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = debugPrint
  L3_2 = "Set blip width"
  L2_2(L3_2)
  L2_2 = playerBlips
  L2_2 = L2_2[A0_2]
  L2_2.width = A1_2
  L2_2 = DoesBlipExist
  L3_2 = playerBlips
  L3_2 = L3_2[A0_2]
  L3_2 = L3_2.blip
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = RemoveBlip
    L3_2 = playerBlips
    L3_2 = L3_2[A0_2]
    L3_2 = L3_2.blip
    L2_2(L3_2)
  end
  L2_2 = L11_1
  L3_2 = A0_2
  L4_2 = playerBlips
  L4_2 = L4_2[A0_2]
  L2_2(L3_2, L4_2)
end
setCustomBlipWidth = L13_1
function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = Citizen
  L1_2 = L1_2.CreateThread
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = SetCursorLocation
    L1_3 = 0.5
    L2_3 = 0.5
    L0_3(L1_3, L2_3)
    L0_3 = false
    while not L0_3 do
      L1_3 = SetCursorSprite
      L2_3 = 11
      L1_3(L2_3)
      L1_3 = IsWaypointActive
      L1_3 = L1_3()
      if L1_3 then
        L0_3 = true
        L1_3 = L8_1
        L1_3 = L1_3()
        L2_3 = GetBlipCoords
        L3_3 = L1_3
        L2_3 = L2_3(L3_3)
        L3_3 = A0_2
        L4_3 = L1_3
        L5_3 = L2_3
        L3_3(L4_3, L5_3)
      end
      L1_3 = Citizen
      L1_3 = L1_3.Wait
      L2_3 = 0
      L1_3(L2_3)
    end
  end
  L1_2(L2_2)
end
placeBlip = L13_1
function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = debugPrint
  L2_2 = "creating a blip"
  L1_2(L2_2)
  L1_2 = placeBlip
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = GetBlipSprite
    L3_3 = A0_3
    L2_3 = L2_3(L3_3)
    L3_3 = GetBlipColour
    L4_3 = A0_3
    L3_3 = L3_3(L4_3)
    L4_3 = GetStreetNameAtCoord
    L5_3 = A1_3.x
    L6_3 = A1_3.y
    L7_3 = A1_3.z
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    L5_3 = {}
    L6_3 = A1_3.x
    L5_3.x = L6_3
    L6_3 = A1_3.y
    L5_3.y = L6_3
    L6_3 = A1_3.z
    L5_3.z = L6_3
    L5_3.type = "coords"
    L6_3 = GetStreetNameFromHashKey
    L7_3 = L4_3
    L6_3 = L6_3(L7_3)
    L5_3.streetName = L6_3
    L5_3.sprite = L2_3
    L5_3.name = "New Blip"
    L5_3.scale = 1.0
    L5_3.alpha = 255
    L5_3.color = L3_3
    L5_3.ticked = false
    L5_3.outline = false
    L5_3.display = 3
    L6_3 = TriggerServerEvent
    L7_3 = "blips_creator:createPlayerBlip"
    L8_3 = L5_3
    L6_3(L7_3, L8_3)
    L6_3 = RemoveBlip
    L7_3 = A0_3
    L6_3(L7_3)
    L6_3 = Citizen
    L6_3 = L6_3.Wait
    L7_3 = 1000
    L6_3(L7_3)
    L6_3 = A0_2
    L7_3 = true
    L6_3(L7_3)
  end
  L1_2(L2_2)
end
createBlip = L13_1
function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = debugPrint
  L5_2 = "creating blip from coords"
  L4_2(L5_2)
  L4_2 = tonumber
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  A0_2 = L4_2 + 0.0
  L4_2 = tonumber
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  A1_2 = L4_2 + 0.0
  L4_2 = tonumber
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  A2_2 = L4_2 + 0.0
  L4_2 = AddBlipForCoord
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = GetBlipCoords
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = GetBlipSprite
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = GetBlipColour
  L8_2 = L4_2
  L7_2 = L7_2(L8_2)
  L8_2 = GetStreetNameAtCoord
  L9_2 = L5_2.x
  L10_2 = L5_2.y
  L11_2 = L5_2.z
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = {}
  L10_2 = L5_2.x
  L9_2.x = L10_2
  L10_2 = L5_2.y
  L9_2.y = L10_2
  L10_2 = L5_2.z
  L9_2.z = L10_2
  L9_2.type = "coords"
  L10_2 = GetStreetNameFromHashKey
  L11_2 = L8_2
  L10_2 = L10_2(L11_2)
  L9_2.streetName = L10_2
  L9_2.sprite = L6_2
  L9_2.name = "New Blip"
  L9_2.scale = 1.0
  L9_2.alpha = 255
  L9_2.color = L7_2
  L9_2.ticked = false
  L9_2.outline = false
  L9_2.display = 3
  L10_2 = RemoveBlip
  L11_2 = L4_2
  L10_2(L11_2)
  L10_2 = TriggerServerEvent
  L11_2 = "blips_creator:createPlayerBlip"
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L10_2 = Citizen
  L10_2 = L10_2.Wait
  L11_2 = 1000
  L10_2(L11_2)
  L10_2 = A3_2
  L11_2 = true
  L10_2(L11_2)
end
createBlipFromCoords = L13_1
function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = debugPrint
  L5_2 = "Creating global blip form coords"
  L4_2(L5_2)
  L4_2 = tonumber
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  A0_2 = L4_2 + 0.0
  L4_2 = tonumber
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  A1_2 = L4_2 + 0.0
  L4_2 = tonumber
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  A2_2 = L4_2 + 0.0
  L4_2 = AddBlipForCoord
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = GetStreetNameAtCoord
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = {}
  L6_2.x = A0_2
  L6_2.y = A1_2
  L6_2.z = A2_2
  L6_2.type = "coords"
  L7_2 = GetStreetNameFromHashKey
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L6_2.streetName = L7_2
  L6_2.sprite = 1
  L6_2.name = "New Blip"
  L6_2.scale = 1.0
  L6_2.alpha = 255
  L6_2.color = 0
  L6_2.ticked = false
  L6_2.outline = false
  L6_2.display = 3
  L6_2.isGlobal = true
  L7_2 = SetBlipAsShortRange
  L8_2 = L4_2
  L9_2 = true
  L7_2(L8_2, L9_2)
  L7_2 = RemoveBlip
  L8_2 = L4_2
  L7_2(L8_2)
  L7_2 = TriggerServerEvent
  L8_2 = "blips_creator:createGlobalBlip"
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L7_2 = Citizen
  L7_2 = L7_2.Wait
  L8_2 = 1000
  L7_2(L8_2)
  L7_2 = A3_2
  L8_2 = true
  L7_2(L8_2)
end
createGlobalBlipFromCoords = L13_1
function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = debugPrint
  L2_2 = "Creating global blip"
  L1_2(L2_2)
  L1_2 = SetCursorLocation
  L2_2 = 0.5
  L3_2 = 0.5
  L1_2(L2_2, L3_2)
  L1_2 = false
  while not L1_2 do
    L2_2 = SetCursorSprite
    L3_2 = 11
    L2_2(L3_2)
    L2_2 = IsWaypointActive
    L2_2 = L2_2()
    if L2_2 then
      L1_2 = true
      L2_2 = L8_1
      L2_2 = L2_2()
      L3_2 = GetBlipCoords
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      L4_2 = GetBlipSprite
      L5_2 = L2_2
      L4_2 = L4_2(L5_2)
      L5_2 = GetBlipColour
      L6_2 = L2_2
      L5_2 = L5_2(L6_2)
      L6_2 = GetStreetNameAtCoord
      L7_2 = L3_2.x
      L8_2 = L3_2.y
      L9_2 = L3_2.z
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = {}
      L8_2 = L3_2.x
      L7_2.x = L8_2
      L8_2 = L3_2.y
      L7_2.y = L8_2
      L8_2 = L3_2.z
      L7_2.z = L8_2
      L7_2.type = "coords"
      L8_2 = GetStreetNameFromHashKey
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      L7_2.streetName = L8_2
      L7_2.sprite = L4_2
      L7_2.name = "New Blip"
      L7_2.scale = 1.0
      L7_2.alpha = 255
      L7_2.color = L5_2
      L7_2.ticked = false
      L7_2.outline = false
      L7_2.display = 3
      L7_2.isGlobal = true
      L8_2 = TriggerServerEvent
      L9_2 = "blips_creator:createGlobalBlip"
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L8_2 = RemoveBlip
      L9_2 = L2_2
      L8_2(L9_2)
      L8_2 = Citizen
      L8_2 = L8_2.Wait
      L9_2 = 1000
      L8_2(L9_2)
      L8_2 = A0_2
      L9_2 = {}
      L8_2(L9_2)
    end
    L2_2 = Citizen
    L2_2 = L2_2.Wait
    L3_2 = 0
    L2_2(L3_2)
  end
end
createGlobalBlip = L13_1
function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = GetStreetNameAtCoord
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = GetStreetNameFromHashKey
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = TriggerServerEvent
  L6_2 = "blips_creator:duplicateBlip"
  L7_2 = tonumber
  L8_2 = A0_2
  L7_2 = L7_2(L8_2)
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end
duplicateBlip = L13_1
function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = debugPrint
  L2_2 = "Deleting a blip"
  L1_2(L2_2)
  L1_2 = tonumber
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2 = L1_2
  L1_2 = DoesBlipExist
  L2_2 = playerBlips
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2.blip
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = RemoveBlip
    L2_2 = playerBlips
    L2_2 = L2_2[A0_2]
    L2_2 = L2_2.blip
    L1_2(L2_2)
  end
  L1_2 = playerBlips
  L1_2[A0_2] = nil
  L1_2 = TriggerServerEvent
  L2_2 = "blips_creator:deleteBlip"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
deleteBlip = L13_1
function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = debugPrint
  L3_2 = "Sharing a blip"
  L2_2(L3_2)
  L2_2 = tonumber
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A1_2 = L2_2
  L2_2 = TriggerServerEvent
  L3_2 = "blips_creator:shareBlipToPlayerId"
  L4_2 = A0_2
  L5_2 = playerBlips
  L5_2 = L5_2[A1_2]
  L2_2(L3_2, L4_2, L5_2)
end
shareBlipToPlayerId = L13_1
function L13_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = debugPrint
  L1_2 = "Refreshing blips"
  L0_2(L1_2)
  L0_2 = pairs
  L1_2 = playerBlips
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = DoesBlipExist
    L7_2 = L5_2.blip
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = RemoveBlip
      L7_2 = L5_2.blip
      L6_2(L7_2)
    end
  end
  L0_2 = TriggerServerPromise
  L1_2 = "blips_creator:getPlayerBlips"
  L0_2 = L0_2(L1_2)
  playerBlips = L0_2
  L0_2 = L12_1
  L0_2()
end
L14_1 = RegisterNetEvent
L15_1 = "blips_creator:refreshBlips"
L16_1 = L13_1
L14_1(L15_1, L16_1)
function L14_1()
  local L0_2, L1_2
  L0_2 = L0_1
  if not L0_2 then
    L0_2 = true
    L0_1 = L0_2
    L0_2 = L13_1
    L0_2()
    L0_2 = TriggerServerPromise
    L1_2 = "blips_creator:isAdmin"
    L0_2 = L0_2(L1_2)
    L6_1 = L0_2
  end
end
L15_1 = Citizen
L15_1 = L15_1.CreateThread
L16_1 = L14_1
L15_1(L16_1)
L15_1 = RegisterNetEvent
L16_1 = "blips_creator:giveNewBlip"
L15_1(L16_1)
L15_1 = AddEventHandler
L16_1 = "blips_creator:giveNewBlip"
function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = debugPrint
  L3_2 = "Receiving new blip"
  L2_2(L3_2)
  L2_2 = true
  L3_2 = string
  L3_2 = L3_2.format
  L4_2 = language
  L4_2 = L4_2.confirm_blip
  L5_2 = A0_2
  L6_2 = A1_2.name
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = AddTextEntry
  L5_2 = "blips_creator_confirm"
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  while L2_2 do
    L4_2 = Citizen
    L4_2 = L4_2.Wait
    L5_2 = 0
    L4_2(L5_2)
    L4_2 = DisplayHelpTextThisFrame
    L5_2 = "blips_creator_confirm"
    L6_2 = false
    L4_2(L5_2, L6_2)
    L4_2 = IsControlJustReleased
    L5_2 = 0
    L6_2 = 191
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L2_2 = false
      L4_2 = TriggerServerEvent
      L5_2 = "blips_creator:createPlayerBlip"
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    else
      L4_2 = IsControlJustReleased
      L5_2 = 0
      L6_2 = 194
      L4_2 = L4_2(L5_2, L6_2)
      if L4_2 then
        L2_2 = false
      end
    end
  end
end
L15_1(L16_1, L17_1)
function L15_1(A0_2)
  local L1_2
end
L16_1 = RegisterNetEvent
L17_1 = "blips_creator:editBlip"
L18_1 = L15_1
L16_1(L17_1, L18_1)
function L16_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = PlayerPedId
  L0_2 = L0_2()
  L1_2 = GetEntityCoords
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = vector3
  L3_2 = 0
  L4_2 = 0
  L5_2 = 1
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L1_2 = L1_2 - L2_2
  L2_2 = {}
  L3_2 = string
  L3_2 = L3_2.format
  L4_2 = "%.2f"
  L5_2 = L1_2.x
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.x = L3_2
  L3_2 = string
  L3_2 = L3_2.format
  L4_2 = "%.2f"
  L5_2 = L1_2.y
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.y = L3_2
  L3_2 = string
  L3_2 = L3_2.format
  L4_2 = "%.2f"
  L5_2 = L1_2.z
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.z = L3_2
  return L2_2
end
L17_1 = RegisterNUICallback
L18_1 = "getCurrentCoords"
function L19_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = L16_1
  L3_2 = L3_2()
  L2_2(L3_2)
end
L17_1(L18_1, L19_1)
L17_1 = Citizen
L17_1 = L17_1.CreateThread
function L18_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = Citizen
  L0_2 = L0_2.Wait
  L1_2 = 600000
  L0_2(L1_2)
  L0_2 = DoesEntityExist
  L1_2 = PlayerPedId
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L1_2()
  L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  while not L0_2 do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 5000
    L0_2(L1_2)
  end
  L0_2 = IsEntityPositionFrozen
  L1_2 = PlayerPedId
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L1_2()
  L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  while L0_2 do
    L0_2 = Citizen
    L0_2 = L0_2.Wait
    L1_2 = 5000
    L0_2(L1_2)
  end
  L0_2 = GetHashKey
  L1_2 = "L1_1"
  L0_2 = L0_2(L1_2)
  L1_2 = IsModelValid
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = GetModelDimensions
  L3_2 = L0_2
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L3_2 - L2_2
  L5_2 = TriggerServerEvent
  L6_2 = Utils
  L6_2 = L6_2.eventsPrefix
  L7_2 = ":playerConnected"
  L6_2 = L6_2 .. L7_2
  L7_2 = L1_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end
L17_1(L18_1)
function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = GetGamePool
  L2_2 = "CObject"
  L1_2 = L1_2(L2_2)
  L2_2 = 1
  L3_2 = #L1_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L1_2[L5_2]
    L7_2 = GetEntityModel
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = GetHashKey
    L9_2 = "L1_1"
    L8_2 = L8_2(L9_2)
    if L7_2 == L8_2 then
      L7_2 = DeleteEntity
      L8_2 = L6_2
      L7_2(L8_2)
    end
  end
  L2_2 = A0_2
  L2_2()
end
L18_1 = RegisterNetEvent
L19_1 = "onResourceStop"
function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if A0_2 ~= L1_2 then
    return
  end
  L1_2 = promise
  L1_2 = L1_2.new
  L1_2 = L1_2()
  L2_2 = L17_1
  function L3_2()
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.resolve
    L0_3(L1_3)
  end
  L2_2(L3_2)
  L2_2 = Citizen
  L2_2 = L2_2.Await
  L3_2 = L1_2
  L2_2(L3_2)
end
L18_1(L19_1, L20_1)
L18_1 = false
function L19_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = L18_1
  if L0_2 then
    return
  end
  L0_2 = CreateRuntimeTxd
  L1_2 = "custom_minimap"
  L0_2 = L0_2(L1_2)
  L1_2 = CreateRuntimeTextureFromImage
  L2_2 = L0_2
  L3_2 = "custom_sprites"
  L4_2 = "utils/miscellaneous/imgs/blips_texturesheet_ng_custom.png"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if 0 == L0_2 or 0 == L1_2 then
    L2_2 = Citizen
    L2_2 = L2_2.Wait
    L3_2 = 1000
    L2_2(L3_2)
    L2_2 = L19_1
    L2_2()
    return
  else
    L2_2 = "minimap"
    L3_2 = "blips_texturesheet_ng"
    L4_2 = RemoveReplaceTexture
    L5_2 = L2_2
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = AddReplaceTexture
    L5_2 = L2_2
    L6_2 = L3_2
    L7_2 = "custom_minimap"
    L8_2 = "custom_sprites"
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = true
    L18_1 = L4_2
  end
  L2_2 = print
  L3_2 = "Sprites loaded"
  L2_2(L3_2)
end
L20_1 = Citizen
L20_1 = L20_1.CreateThread
function L21_1()
  local L0_2, L1_2
  L0_2 = Citizen
  L0_2 = L0_2.Wait
  L1_2 = 5000
  L0_2(L1_2)
  L0_2 = L19_1
  L0_2()
end
L20_1(L21_1)
L20_1 = RegisterNetEvent
L21_1 = Utils
L21_1 = L21_1.eventsPrefix
L22_1 = ":refreshSprites"
L21_1 = L21_1 .. L22_1
function L22_1()
  local L0_2, L1_2
  L0_2 = Citizen
  L0_2 = L0_2.Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = L19_1
  L0_2()
end
L20_1(L21_1, L22_1)
L20_1 = RegisterNUICallback
L21_1 = "nuiReady"
function L22_1()
  local L0_2, L1_2, L2_2
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.action = "loadSprites"
  L2_2 = spritesData
  L1_2.spritesIDs = L2_2
  L0_2(L1_2)
end
L20_1(L21_1, L22_1)
