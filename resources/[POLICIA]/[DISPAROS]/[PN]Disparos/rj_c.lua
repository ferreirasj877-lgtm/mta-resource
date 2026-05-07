---███████████         █████
---░░███░░░░░███       ░░███ 
--- ░███    ░███        ░███ 
--- ░██████████         ░███ 
--- ░███░░░░░███        ░███ 
--- ░███    ░███  ███   ░███ 
--- █████   █████░░████████  
---░░░░░   ░░░░░  ░░░░░░░░   

local x, y = guiGetScreenSize()
local link = "http://mta/"..getResourceName(getThisResource()).."/html/index.html"
local browser = createBrowser(x, y, true, true, false)



addEventHandler("onClientBrowserCreated", browser, function()
   loadBrowserURL(source, link)
   triggerEvent( "loadBrowserFunctions", getRootElement( ), browser )
   SendNUIMessage(browser, { action = "showAll" })
end)


function SendNUIMessage(browser, table)
   if isElement(browser) and type(table) == "table" then
      return executeBrowserJavascript(browser, 'window.postMessage('..toJSON(table)..'[0])')
   end
end

function dxNUI()

    dxDrawImage(0, 0, x, y, browser)

end
addEventHandler('onClientRender', getRootElement(), dxNUI) 

addEvent('NotifyPush', true)
addEventHandler('NotifyPush', getRootElement(),  function (title, text, code, street)
    SendNUIMessage(browser, { action = "notify", data = {title = title,  code = code, street = street} })
 --   playSound( 'sound.wav' )
end)
