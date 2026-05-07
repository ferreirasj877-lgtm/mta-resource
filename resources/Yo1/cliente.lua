---Dibujar texto en pantalla
local screenW, screenH = guiGetScreenSize()

local x, y = guiGetScreenSize()
local xy, yx = (x/1920), (x/1080)

local font = dxCreateFont('font.ttf', xy*17)

addEventHandler("onClientRender", root,
    function()

        local yo = getElementData(getLocalPlayer(), 'yo')

        if not yo or yo == '' or #yo < 0 then

            dxDrawText("Usa /yo para ponerte una descripcion a tu personaje", screenW * 0.2437, screenH * 0.9600, screenW * 0.7031, screenH * 0.9115, tocolor(255, 255, 255, 255), 1.00, font, "center", "center", false, false, false, false, false)

        else

            dxDrawText('Tu /yo: '..yo, screenW * 0.2437, screenH * 0.9600, screenW * 0.7031, screenH * 0.9115, tocolor(255, 255, 255, 255), 1.00, font, "center", "center", false, false, false, false, false)

        end
    end
)

---Dibujar yo en jugadores

local drawDistance = 10
g_StreamedInPlayers = {}

function onClientRender()
  local cx, cy, cz, lx, ly, lz = getCameraMatrix()
  for k, player in pairs(g_StreamedInPlayers) do
    if isElement(player) and isElementStreamedIn(player) and player ~= getLocalPlayer() then
      do
        local vx, vy, vz = getPedBonePosition(player, 8)
        local dist = getDistanceBetweenPoints3D(cx, cy, cz, vx, vy, vz)
        if dist < drawDistance and isLineOfSightClear(cx, cy, cz, vx, vy, vz, true, false, false) then
          local x, y = getScreenFromWorldPosition(vx, vy, vz + 0.3)
          
          if x and y then

            local name = getElementData(player, 'yo')
            local name2 = getElementData(player, 'yo')

            if name and #name > 0 then

              local w = dxGetTextWidth(name, 1, font)
              local h = dxGetFontHeight(1, font)

              if w and h then

                dxDrawText(name2, x - 1 - w / 2, y - 1 - h - 12, w, h, tocolor(0, 0, 0), 1, font)
                dxDrawColorText(name, x - w / 2, y - h - 12, w, h, tocolor(getPlayerNametagColor(player)), 1, font)

              end

            end

          end
        end
      end
    else
      table.remove(g_StreamedInPlayers, k)
    end
  end
end
addEventHandler("onClientRender", root, onClientRender)

function onClientElementStreamIn()

  if getElementType(source) == "player" and source ~= getLocalPlayer() then

    setPlayerNametagShowing(source, false)
    table.insert(g_StreamedInPlayers, source)

  end

end
addEventHandler("onClientElementStreamIn", root, onClientElementStreamIn)

function onClientResourceStart(startedResource)

  local players = getElementsByType("player")

  for k, v in pairs(players) do

    if isElementStreamedIn(v) and v ~= getLocalPlayer() then

      setPlayerNametagShowing(v, false)
      table.insert(g_StreamedInPlayers, v)

    end

  end

end
addEventHandler("onClientResourceStart", resourceRoot, onClientResourceStart)

function dxDrawColorText(str, ax, ay, bx, by, color, scale, font)
  local pat = "(.-)#(%x%x%x%x%x%x)"
  local s, e, cap, col = str:find(pat, 1)
  local last = 1
  while s do
    if cap == "" and col then
      color = tocolor(tonumber("0x" .. col:sub(1, 2)), tonumber("0x" .. col:sub(3, 4)), tonumber("0x" .. col:sub(5, 6)), 255)
    end
    if s ~= 1 or cap ~= "" then
      local w = dxGetTextWidth(cap, scale, font)
      dxDrawText(cap, ax, ay, ax + w, by, color, scale, font)
      ax = ax + w
      color = tocolor(tonumber("0x" .. col:sub(1, 2)), tonumber("0x" .. col:sub(3, 4)), tonumber("0x" .. col:sub(5, 6)), 255)
    end
    last = e + 1
    s, e, cap, col = str:find(pat, last)
  end
  if last <= #str then
    cap = str:sub(last)
    local w = dxGetTextWidth(cap, scale, font)
    dxDrawText(cap, ax, ay, ax + w, by, color, scale, font)
  end
end
