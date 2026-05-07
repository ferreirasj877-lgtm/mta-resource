local monitor = {guiGetScreenSize()};
local sx, sy = (monitor[1]/1920), (monitor[2]/1080);
local font1 = dxCreateFont('assets/dinheiro.ttf', sx*25);
local font2 = dxCreateFont('assets/pv.ttf', sx*20);
local _svg = [[

    <svg width="88" height="58" viewBox="0 0 88 58" fill="none" xmlns="http://www.w3.org/2000/svg">
        <path d="M19.7835 1.97868L0.955959 53.9787C0.247796 55.9346 1.69662 58 3.77676 58H66.8436C68.132 58 69.2766 57.1773 69.6872 55.956L87.1699 3.95603C87.8235 2.01203 86.3773 0 84.3263 0H22.6043C21.3413 0 20.2135 0.791082 19.7835 1.97868Z" fill="white"/>
    </svg>

]]
local texture = svgCreate(sx*88, sy*58, _svg);
dxSetTextureEdge(texture, 'mirror')

local components = { 
    
    "weapon", 
    "ammo", 
    "health", 
    "clock", 
    "money", 
    "breath", 
    "armour", 
    "wanted" 

};

addEventHandler('onClientRender', root, function()

    local sede = getElementData(localPlayer, 'sede') or 100;
    local pv = getElementData(localPlayer, 'Bank:Caixa') or 0;
    local hunger = getElementData(localPlayer, 'hunger') or 100;
    local stamina = getElementData(localPlayer, 'AirNew:Sono') or 100;
    local heart = getElementHealth(localPlayer);
    local armor = getPedArmor(localPlayer);
    local dinheiro = getPlayerMoney(localPlayer);

    Cartucho = getPedAmmoInClip(localPlayer)
    Municion = getPedTotalAmmo(localPlayer)-Cartucho

      
    dxDrawImageSection(sx*1494, sy*39+2, sx*88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(0, 0, 0, 50));
    dxDrawImageSection(sx*1494, sy*39, sx*88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(50, 50, 50));
    dxDrawImageSection(sx*1494, sy*97 - ((sy*58)*stamina/100), sx*88, (sy*0) + ((sy*58)*stamina/100), 0, sy*58 - ((sy*58)*stamina/100), sx*88, sy*((58)*stamina/100), texture, 0, 0, 0, tocolor(255, 0, 0, 255));

    dxDrawImageSection(sx*1569.6, sy*39+2, sx *88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(0, 0, 0, 50));
    dxDrawImageSection(sx*1569.6, sy*39, sx*88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(50, 50, 50));
    dxDrawImageSection(sx*1569.5, sy*97 - ((sy*58)*sede/100), sx*88, (sy*0) + ((sy*58)*sede/100), 0, sy*58 - ((sy*58)*sede/100), sx*88, sy*((58)*sede/100), texture, 0, 0, 0, tocolor(255, 0, 0, 255));
   
    dxDrawImageSection(sx*1644, sy*39+2, sx*88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(0, 0, 0, 50));
    dxDrawImageSection(sx*1644, sy*39, sx*88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(50, 50, 50));
    dxDrawImageSection(sx*1644, sy*97 - ((sy*58)*hunger/100), sx*88, (sy*0) + ((sy*58)*hunger/100), 0, sy*58 - ((sy*58)*hunger/100), sx*88, sy*((58)*hunger/100), texture, 0, 0, 0, tocolor(255, 0, 0, 255));
   
    dxDrawImageSection(sx*1718, sy*39+2, sx*88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(0, 0, 0, 50));
    dxDrawImageSection(sx*1718, sy*39, sx*88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(50, 50, 50));
    dxDrawImageSection(sx*1718, sy*97 - ((sy*58)*armor/100), sx*88, (sy*0) + ((sy*58)*armor/100), 0, sy*58 - ((sy*58)*armor/100), sx*88, sy*((58)*armor/100), texture, 0, 0, 0, tocolor(255, 0, 0, 255));

    dxDrawImageSection(sx*1792, sy*39+2, sx*88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(0, 0, 0, 50));
    dxDrawImageSection(sx*1792, sy*39, sx*88, sy*58, 0, 0, sx*88, sy*58, texture, 0, 0, 0, tocolor(50, 50, 50));
    dxDrawImageSection(sx*1792, sy*97 - ((sy*58)*heart/100), sx*88, (sy*0) + ((sy*58)*heart/100), 0, sy*58 - ((sy*58)*heart/100), sx*88, sy*((58)*heart/100), texture, 0, 0, 0, tocolor(255, 0, 0, 255));

    dxDrawImage(sx*1528, sy*55, sy*320, sy*27, 'assets/vector.png');

    dxDrawText('DINERO EFECTIVO: '..formatNumber(dinheiro, '.'), sx*1651, sy*106, (sx*213) + (sx*1651), (sy*30) + (sy*106), tocolor(255, 255, 255), sx*1.00, font1, 'right', 'center');
    dxDrawText('DINERO BANCO: '..formatNumber(pv, '.'), sx*1651, sy*136, (sx*213) + (sx*1651), (sy*30) + (sy*136), tocolor(200, 200, 200), sx*1.00, font2, 'right', 'center');
    dxDrawText(Cartucho.."/"..Municion, 1063, 72, 1178, 91, tocolor(255, 255, 255, 255), 0.80, font1, "left", "top", false, false, false, false, false)
    dxDrawText(getZoneName(getElementPosition(localPlayer)), 1078, 5, 1231, 22, tocolor(255, 255, 255, 255), 0.70, font1, "left", "top", false, false, false, false, false)
end)


addEventHandler("onClientResourceStart", resourceRoot,
function ()

	for _, v in ipairs( components ) do

		setPlayerHudComponentVisible( v, false );

	end

end);


function formatNumber(number, sep)
	assert(type(tonumber(number))=="number", "Bad argument @'formatNumber' [Expected number at argument 1 got "..type(number).."]")
	assert(not sep or type(sep)=="string", "Bad argument @'formatNumber' [Expected string at argument 2 got "..type(sep).."]")
	local money = number
	for i = 1, tostring(money):len()/3 do
		money = string.gsub(money, "^(-?%d+)(%d%d%d)", "%1"..sep.."%2")
	end
	return money
end