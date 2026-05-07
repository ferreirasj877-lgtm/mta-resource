
arvore01 = createMarker (-1939.79248, -2368.26685, 31.11669, "cylinder", 1.0, 0, 255, 111, 170,source )--MARKER 	
coletar01 = createMarker (-1936.56323, -2371.01733, 30.89905, "cylinder", 1.0, 0, 255, 111, 170,source )
			   
 guardar01 = createMarker (-1971.86926, -2391.27417, 30.62500, "cylinder", 1.0, 0, 255, 111, 170,source )--MARKE
 maquina01 = createMarker (-1979.10913, -2390.17163, 30.62500, "cylinder", 1.0, 0, 255, 111, 170,source )--MARKER
                 
                     
caixa01 = createMarker (-1990.33081, -2383.50952, 31.33006, "cylinder", 1.0, 0, 255, 111, 170,source )--MARKER
colocar01 = createMarker (-1991.94971, -2382.97900, 31.33006, "cylinder", 1.0, 0, 255, 111, 170,source )--MARKER
 

                                                        	            
setElementVisibleTo(arvore01, root, false)    
setElementVisibleTo(coletar01, root, false) 
setElementVisibleTo(guardar01, root, false) 
setElementVisibleTo(maquina01, root, false) 
setElementVisibleTo(caixa01, root, false) 
setElementVisibleTo(colocar01, root, false) 

hqlenhador = "infos" -- /HQ -- Localiza / Deslocaliza o Seu Local de Trabalho

--------------------------------------------------------------------------------


local HQLenhadorBlip = createBlip ( -2007.0322265625, -2370.03125, 30.625 )
setElementVisibleTo ( HQLenhadorBlip, root, false )



function VerificarBlipEmprego(player)
  if player then
  acc = getPlayerAccount ( player )
  if isGuestAccount ( acc ) then return end
  setElementVisibleTo ( HQLenhadorBlip, player, false )
  end
end

setTimer(
function()
	for i, pl in pairs(getElementsByType("player")) do
		if pl ~= (false or nil) then
		    if getElementData ( pl, "Lenhador" )then return end
			   VerificarBlipEmprego(pl)
		end
	end
end,
3000,0)

function ComandoHQLenhador ( source )
    if getElementData ( source, "Lenhador" ) then
	if isElementVisibleTo ( HQLenhadorBlip, source ) then
	exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Desmarcado do Mapa!", "info")		
	setElementVisibleTo ( HQLenhadorBlip, source, false )
	elseif isElementVisibleTo (HQLenhadorBlip, source) == false then
	setElementVisibleTo ( HQLenhadorBlip, source, true )
	exports.YM_DxMessages:addBox(source, "Seu Local de Trabalho foi Marcado no Mapa", "success")
end
end	
end    
addCommandHandler ( hqlenhador, ComandoHQLenhador )



--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==Mensagens MARKER--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-
function msgmarker(source)
	if getElementData(source, "Lenhador") == true and isElementVisibleTo(arvore01, source) then
		exports.YM_DxMessages:addBox(source, " Digite /cortararvore para corta a árvore e coletar as madeiras","info")
	end
end
addEventHandler("onMarkerHit", arvore01, msgmarker)



function msgmarker(source)
	if getElementData(source, "Lenhador") == true and isElementVisibleTo(coletar01, source) then
		exports.YM_DxMessages:addBox(source, " Digite /coletarmadeira para coletar a madeira cortada","info")
	end
end
addEventHandler("onMarkerHit", coletar01, msgmarker)


function msgmarker(source)
	if getElementData(source, "Lenhador") == true and isElementVisibleTo(guardar01, source) then
		exports.YM_DxMessages:addBox(source, " Digite /guardarmadeira para por as madeiras coletadas para a fabricaçáo","info")
	end
end
addEventHandler("onMarkerHit", guardar01, msgmarker)



function msgmarker(source)
	if getElementData(source, "Lenhador") == true and isElementVisibleTo(maquina01, source) then
		exports.YM_DxMessages:addBox(source, " Digite /ligarmaquina para começar o processo de limpeza e corte das madeiras coletadas","info")
	end
end
addEventHandler("onMarkerHit", maquina01, msgmarker)


function msgmarker(source)
	if getElementData(source, "Lenhador") == true and isElementVisibleTo(caixa01, source) then
		exports.YM_DxMessages:addBox(source, " Digite /pegarmadeira para pegar as madeiras prontas e carrega-las no caminhão","info")
	end
end
addEventHandler("onMarkerHit", caixa01, msgmarker)



function msgmarker(source)
	if getElementData(source, "Lenhador") == true and isElementVisibleTo(colocar01, source) then
		exports.YM_DxMessages:addBox(source, " Digite /colocarmadeira para guardar a madeira dentro do caminhão","info")
	end
end
addEventHandler("onMarkerHit", colocar01, msgmarker)




efeito1 = {} -- Tabela vazia

madeira1 = {} -- Tabela vazia

arvore1 = {} -- Tabela vazia
arvore2 = {} -- Tabela vazia----



caixa1 = {} -- Tabela vazia
caixa4 = {} -- Tabela vazia



--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-=ARVORE COLETAR -GUARDAR -==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==- 
 function arvore(source)
	if getElementData(source, "Lenhador", true) then
        if isElementWithinMarker(source, arvore01) and isElementVisibleTo(arvore01, source) then 
               toggleAllControls (source, false)
				setElementVisibleTo(arvore01, source, false)
      
				setElementVisibleTo(blip1, source, false)
                setPedRotation(source, 270)			
                setElementPosition(source,-1939.79248, -2368.26685, 31.11669)
				
				exports.YM_DxMessages:addBox(source, "[Lenhador] Aguarde 10 segundos para cortar a árvore e coletar as madeira no chão","info")
			    efeito1[source] = createObject (2046, -1938.7998046875, -2368, 31, 0,0,0) 
			    setPedAnimation(source,"CHAINSAW", "csaw_part", 30000, true, false, false, false) 
				
				triggerClientEvent(source, "som", source)	
			  setTimer( function ()	
		
       			  
		      madeira1[source] = createObject (18609, -1932.7998046875, -2372.2001953125, 30.700000762939, 0.7470703125, 1.99951171875, 49.971313476563) 
			  setElementVisibleTo(coletar01, source, true)
			  toggleAllControls (source, true)
			   end, 10000, 1)  

		setTimer( function ()	


		destroyElement(efeito1[source]) 
		end, 10000, 1) 		
	end 
							
				 end
 end
 addCommandHandler("cortararvore",arvore)
 
 
 
  function coletar(source)
	if getElementData(source, "Lenhador", true) then
        if isElementWithinMarker(source, coletar01) and isElementVisibleTo(coletar01, source) then  
	 
                setPedRotation(source, 270)	
			    setElementVisibleTo(blip2, source, true)	
				setElementVisibleTo(coletar01, source, false)
			    setElementPosition(source,-1936.56323, -2371.01733, 30.89905)
				 setPedAnimation(source,"CARRY", "crry_prtial", 0.0, false, false, false) 	
                  exports.YM_DxMessages:addBox(source, "[Lenhador] Você coletou a madeira, leve-as para processamento de corte e limpeza", "success")
			   
				  
		 
                         x, y, z = getElementPosition (source)
                        saco = createObject (18609, x, y, z)
						exports.bone_attach:attachElementToBone (saco, source,2,0,0,0,0,0,0) 
	
         
   
	                   setElementVisibleTo(guardar01, source, true)

		end 
				 end
 end
 addCommandHandler("coletarmadeira",coletar)
 
 
 
 
   function guardar(source)
	if getElementData(source, "Lenhador", true) then
        if isElementWithinMarker(source, guardar01) and isElementVisibleTo(guardar01, source) then 
setElementVisibleTo(guardar01,source, false)		
		
               	
      			setElementVisibleTo(blip2, source, false)
                setElementPosition(source, -1971.86926, -2391.27417, 30.62500)				
                 setPedAnimation(source,"CARRY", "putdwn",60000, false, false, false, false)-------   
                  
                exports.YM_DxMessages:addBox(source, "[Lenhador] Você guardou a madeira prepare a máquina para a limpeza e os corte pequeno das madeiras", "info")
			   					                          
				 
              
				destroyElement(saco)
                   
						
 			      	 
				 arvore1[source]= createObject (18609, -1970.5999755859, -2394.8999023438, 30.700000762939, 358.74829101563, 357.99890136719, 49.953674316406) 		
				 
	 	  
			setElementVisibleTo(maquina01,source, true)

				 end
				end 
 end
 addCommandHandler("guardarmadeira",guardar)
 

 
	function maquina(source)
		if getElementData(source, "Lenhador", true) then
        if isElementWithinMarker(source,maquina01) and isElementVisibleTo(maquina01, source) then 
setElementVisibleTo(maquina01,source, false)	    
	               toggleAllControls (source, false)
     		
     				setElementVisibleTo(blip3, source, true) 
                setElementPosition(source, -1979.10913, -2390.17163, 30.62500)				
                 setPedAnimation(source,"CASINO", "Slot_bet_01",60000, false, false, false, false)-------   
        
                exports.YM_DxMessages:addBox(source, "[Lenhador] Você ligou a máquina, aguarde o processo de limpeza e corte da madeira para recolher", "info")
			                           

              setTimer( function ()
			
			  toggleAllControls (source, true)
			  setElementVisibleTo(caixa01,source, true)	
			end, 60000, 1)		   
									   
              
						destroyElement(arvore1[source])
                   
		
 			      arvore2[source] = createObject (18609, -1982.4000244141, -2392.1999511719, 31.299999237061, 358.98931884766, 1.9940185546875, 50.026245117188) 		
				  	
			     caixa1[source] = createObject (18609, -1986.5, -2389.1999511719,30.700000762939,355.11364746094, 314.02770996094, 43.957458496094) 

			
               
	
					triggerClientEvent(source, "som2", source)	
		end 
  
				 end
 end
 addCommandHandler("ligarmaquina",maquina)
 
 
 
 
 
  
 
	function caixa(source)
		if getElementData(source, "Lenhador", true) then
        if isElementWithinMarker(source, caixa01) and isElementVisibleTo(caixa01, source) then 	  
        setElementVisibleTo(caixa01, source, false)		
                  toggleAllControls (source, false)
                setPedRotation(source, 190)			
                setElementPosition(source, -1990.33081, -2383.50952, 31.33006)				
          setElementVisibleTo(blip3, source, false)
         
               exports.YM_DxMessages:addBox(source, "[Lenhador] Aguarde para terminar de cortar e limpar as madeiras, logo após, recolher e carrega-las no caminhão", "info")
			   					                          
				 caixa1[source] = createObject (18609, -1986.5, -2389.1999511719,30.700000762939,355.11364746094, 314.02770996094, 43.957458496094) 

              
                 
						  setTimer( function ()
						  toggleAllControls (source, true)
						  	setElementVisibleTo(colocar01, source, true)

							end, 5000, 1)


			      destroyElement(caixa1[source])
                  destroyElement(arvore2[source])				  
               
				setPedAnimation(source,"CARRY", "crry_prtial", 0.0, false, false, false) 	  
				
				  x, y, z = getElementPosition (source)
                        saco = createObject (18609, x, y, z)
						exports.bone_attach:attachElementToBone (saco, source,2,0,0,0,0,0,0)  
                                                       
						end
           
				 end
 end
 addCommandHandler("pegarmadeira",caixa)
 
 
 
 
 
	function colocar(source)
		if getElementData(source, "Lenhador", true) then
        if isElementWithinMarker(source, colocar01) and isElementVisibleTo(colocar01, source) then  
                  toggleAllControls (source, false)
            	setElementVisibleTo(colocar01, source, false)
				rekka = createVehicle (455, -1995.8000488281, -2378.3999023438, 31.200000762939, 0, 0, 40) -----LOCAL VEICULO 
                setElementData(rekka,"VIP->OWNER",getPlayerName(source))
                setElementPosition(source, -1991.94971, -2382.97900, 31.33006)				
   
                 setPedAnimation(source,"CARRY", "putdwn", 30000, true, false, false, false)
                exports.YM_DxMessages:addBox(source, "[Lenhador] Você está carregando a carga de madeira no caminhão/ quando terminar faça a entrega na empresa", "info")
			
						
						
                caixa1[source] = createObject (18609, -1986.5, -2389.1999511719,30.700000762939,355.11364746094, 314.02770996094, 43.957458496094) 

			   
				
 			    caixa4[source] = createObject (18609, -1986.5, -2389.1999511719,30.700000762939,355.11364746094, 314.02770996094, 43.957458496094) 

		 
                  setTimer( function ()
				  destroyElement(caixa4[source])
				  destroyElement(caixa1[source])
                    destroyElement(saco)
		               toggleAllControls (source, true)
					   setElementVisibleTo(marker, source, false)
                  	end, 30000, 1)
					

				 end
				end 
 end
 addCommandHandler("colocarmadeira",colocar)
 
 


Lenhador = createMarker(-2007.0322265625, -2370.03125, 30.625,"cylinder", 1.2, 0 ,0 ,0, 0) --MARKER INICIAR TRABALHO
blipJob2 = createBlipAttachedTo (Lenhador, 56)
setElementVisibleTo (blipJob2, root, false)



blip1 = createBlip ( -1939.79248, -2368.26685, 31.11669, 56, 0, 255, 0, 0, 255,0 , 200 )
setElementVisibleTo(blip1, root, false)
setBlipVisibleDistance(blip1, 99999)



blip2 = createBlip ( -1972.98865, -2393.50366, 30.62500, 41, 0, 255, 0, 0, 255,0 , 200 )
setElementVisibleTo(blip2, root, false)
setBlipVisibleDistance(blip2, 200)


blip3 = createBlip ( -1990.25635, -2383.50439, 31.33006, 12, 0, 255, 0, 0, 255,0 , 200 )
setElementVisibleTo(blip3, root, false)
setBlipVisibleDistance(blip3, 200)


blipG = createBlip ( -1986.42224, -2383.81714, 31.26280, 42, 0, 255, 0, 0, 255,0 , 200 )
setElementVisibleTo(blipG, root, false)
setBlipVisibleDistance(blipG, 99999)





local levelnecessario = 80 --- MUDAR AQUI LEVEL PARA EMPREGO
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function lenhadortrabalhar ( source, cmd )
	triggerEvent("RemoverBlip",source)
	if not isElementWithinMarker(source, Lenhador) then 
		return 
	end
		local id = getElementModel ( source ) 
		if not isElementWithinMarker(source, Lenhador) then 
			return 
		end
		local level = getElementData(source,"Level") or 0
		if not (level>= 80) then 
			exports.YM_DxMessages:addBox(source, "[ERROR] Você precisa do Level " ..levelnecessario.. " para começar esse emprego", "error") 
			return 
		end
		local Encaminhamento = getElementData ( source, "Emprego" )
		if Encaminhamento == "Lenhador" then
			setElementData(source,"Skin",id)
			giveWeapon(source, 9, 1,true)
			setElementData(source, "Lenhador", true)
			setPedSkin(source, 16) 
			setElementVisibleTo(arvore01, source, true)
			setElementVisibleTo(blip1, source, true)
			arvore1[source] = createObject (654, -1938.7998046875, -2368, 29.89999961853, 0,0,0) 
			exports.YM_DxMessages:addBox(source, "[Lenhador] Você começou trabalhar de Lenhador vai o local no blip amarelo ", "success")
		else
			exports.YM_DxMessages:addBox(source, "[ERROR] Você Precisa Ser Encaminhado Da Agência De Empregos", "error")
		end
end
addCommandHandler("letrabalhar", lenhadortrabalhar)

-------------------------------------------------------------------------------------------------------
function Hitarlenhador ( source )
if getElementData(source, "Lenhador", true) then
exports.YM_DxMessages:addBox(source, "/letrabalhar Para começar o trabalho", "info")
outputChatBox("/sairemprego Para sair do emprego",source,255,255,255,true)
outputChatBox("/profissao Para ver os comandos do emprego",source,255,255,255,true)
else

exports.YM_DxMessages:addBox(source, "/letrabalhar Para iniciar o emprego de Lenhador", "info")
end
end
addEventHandler("onMarkerHit", Lenhador, Hitarlenhador)


------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function Emprego ( source )
if getElementData(source, "Lenhador", true) then
outputChatBox( "/infos - #9ABDE0Para Marcar / Desmarcar o seu Local de Trabalho",source,255,255,255,true)
outputChatBox( "/cortar Para cortas as árvores",source,255,255,255,true)
outputChatBox( "/coletar Para coletar as madeiras cortadas",source,255,255,255,true)
outputChatBox( "/guardar Para guardar as madeiras no chão para a fabricação",source,255,255,255,true)
outputChatBox( "/ligarmaquina Para iniciar o processo de fabricação de caixas com as madeiras cortadas",source,255,255,255,true)
outputChatBox( "/pegarcaixa Para recolher as caixas fabricadas para a exportação",source,255,255,255,true)
outputChatBox( "/colocarcaixa Para colocar as caixas dentro da carroceria do caminhão",source,255,255,255,true)
else
-- NHE

				 end 
				  end
addCommandHandler("profissao", Emprego )

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

function Sair ( source )
	if getElementData(source, "Lenhador") == true then
		setElementData(source, "Lenhador", false)
		setElementData(source, "Encaminhamento", false)
	
local Skin = getElementData(source,"Skin")
setElementModel ( source, Skin )
setElementData(source,"Skin",0)
        setElementVisibleTo(arvore01, source, false)
        setElementVisibleTo(coletar01, source, false)
		setElementVisibleTo(guardar01, source, false)
		setElementVisibleTo(maquina01, source, false)
		setElementVisibleTo(caixa01, source, false)
		setElementVisibleTo(colocar01, source, false)
		setElementVisibleTo(marker, source, false)
		
		exports.YM_DxMessages:addBox(source, "Voce saiu do emprego de Lenhador", "info")
        setElementVisibleTo(blip1, source, false)
		        setElementVisibleTo(blip1, source, false)
				        setElementVisibleTo(blip2, source, false)
						        setElementVisibleTo(blip3, source, false)
destroyElement(efeito1[source]) 
destroyElement(arvore1[source]) 
destroyElement(arvore2[source]) 
destroyElement(madeira1[source]) 
destroyElement(caixa1[source]) 
destroyElement(caixa4[source]) 
takeWeapon(source, 9, 9999999,true)


	end 
end
addCommandHandler("sairemprego", Sair)


------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------



--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==Iniciar Mod--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==- 

function pickup () 

objects = {                                  

{-2007.0322265625, -2370.03125, 30.625},
} --


for i, pos in ipairs(objects) do
local ob = createObject(1210, unpack(objects[i]))
setObjectScale(ob, 2)
setElementCollisionsEnabled(ob, false)
local x, y, z = getElementPosition(ob)
setTimer(moveObject, 2000, 0, ob, 2000, x, y, z, 0, 0, 360)
end 



collenhador = createColSphere(-2007.0322265625, -2370.03125, 30.625, 1)
end
addEventHandler("onResourceStart", resourceRoot, pickup)

------------------------------------------------------------

tableLocationsX = {}
tableLocationsY = {}
tableLocationsZ = {}

tableMoney = {}
locationCount = 1  --//Location 1

tableLocationsX[1] = -1467.01306 -------CIDADE-RURAL
tableLocationsY[1] = 2647.74658
tableLocationsZ[1] = 55.83594

tableMoney[1] = 22000 -------VALOR ENTREGA



function startScript ()
	--Marker
	  marker = createMarker (-1990.33081, -2383.50952, 31.33006, "cylinder", 1.0, 0,255, 111, 170,source) 
			               
	 setElementVisibleTo(marker, root, false)
	addEventHandler ("onMarkerHit", marker, startMission)
	--Objects and Ped
	
	--addEventHandler ("onPedWasted", getRootElement(), respawnPed)
	--Blip
end

function startMission (hitElement)
	if getElementType (hitElement) == "player" then
			--rekka = createVehicle (455, -1995.8000488281, -2378.3999023438, 31.200000762939, 0, 0, 40) -----LOCAL VEICULO 
			randomLoc = math.random (1, locationCount)
			finish = createMarker (tableLocationsX[randomLoc], tableLocationsY[randomLoc], tableLocationsZ[randomLoc], "cylinder", 3, 0, 200, 55, 255, hitElement)
			blip = createBlip (tableLocationsX[randomLoc], tableLocationsY[randomLoc], tableLocationsZ[randomLoc], 41, 2, 255, 0, 0, 255, 0, 10000, hitElement)
			--addEventHandlers
			addEventHandler ("onTrailerDetach", getRootElement(), trailerDetach)
			addEventHandler ("onVehicleExit", getRootElement(), vehicleExit)
			addEventHandler ("onMarkerHit", finish, reward)
			addEventHandler ("onPlayerQuit", getRootElement(), onQuit)
			--other
			
			destroyElement (startBlip)
			pelaaja = hitElement
			exports.YM_DxMessages:addBox(source, "[Lenhador] Leve a carga de madeira para a empresa para receber", pelaaja, "info")
			setElementPosition (marker, -406, -64, 2.4) --NAO MECHER
			setVehicleVariant (vaunu, 0, 0)
			
		-- end
	else
		return false
	end
end

function trailerDetach ()
	if source == vaunu then
		--destroyThings
		destroyElement (rekka)
		destroyElement (vaunu)
		destroyElement (finish)
		destroyElement (blip)
		--removeEventHandlers
		removeEventHandler ("onTrailerDetach", getRootElement(), trailerDetach)
		removeEventHandler ("onVehicleExit", getRootElement(), vehicleExit)
		removeEventHandler ("onPlayerQuit", getRootElement(), onQuit)
		--other
		setElementPosition (marker, -2448.67944, 2303.15039, 4.97787)
	else
		return false
	end
end

function vehicleExit (leaver)
	if source == rekka and leaver == pelaaja then
		
		exports.YM_DxMessages:addBox(source, "[Lenhador] Volte para o caminhão.  Voçê tem 10 segundos ou irá perder o emprego e não irá receber nada", leaver, "info")
		destroyTimer = setTimer (destroyVehicle, 10000, 1)
		addEventHandler ("onVehicleEnter", getRootElement(), destrTimer)
	else
		return false
	end
end

function destrTimer (thePlayer)
	if source == rekka and thePlayer == pelaaja then
		local team = getPlayerTeam (thePlayer)
		if getTeamName (team) == "Everyone" or getTeamName (team) == "The Police" then
			return false
		else
			killTimer (destroyTimer)
			removeEventHandler ("onVehicleEnter", getRootElement(), destrTimer)
			
		end
	else
		return false
	end
end

function destroyVehicle ()
	if destroyTimer then
		--destroyThings
		destroyElement (rekka)
		destroyElement (vaunu)
		destroyElement (finish)
		destroyElement (blip)
		--removeEventHandlers
		removeEventHandler ("onTrailerDetach", getRootElement(), trailerDetach)
		removeEventHandler ("onVehicleExit", getRootElement(), vehicleExit)
		removeEventHandler ("onVehicleEnter", getRootElement(), destrTimer)
		removeEventHandler ("onPlayerQuit", getRootElement(), onQuit)
		--other
		setElementPosition (marker, -2448.67944, 2303.15039, 4.97787)
	else
		return false
	end
end

function onQuit ()
	if source == pelaaja then
		--destroyThings
		destroyElement (rekka)
		destroyElement (vaunu)
		destroyElement (finish)
		destroyElement (blip)
		--removeEventHandlers
		removeEventHandler ("onTrailerDetach", getRootElement(), trailerDetach)
		removeEventHandler ("onVehicleExit", getRootElement(), vehicleExit)
		removeEventHandler ("onPlayerQuit", getRootElement(), onQuit)
		--other
		setElementPosition (marker, -2448.67944, 2303.15039, 4.97787)
	end
end

function reward (hitElement)
	if hitElement == rekka then
		--other
		exports.YM_DxMessages:addBox (source, "[Lenhador] Você completou a emtrega das madeiras e recebeu " .. tableMoney[randomLoc] .. " Reais", pelaaja, "info")
		setElementPosition (marker, 852.01306, -1373.63733, 12.8)
		palkittava = getVehicleOccupant (rekka, 0)
		givePlayerMoney (palkittava, tableMoney[randomLoc])
		--destroyThings
		destroyElement (rekka)
		destroyElement (vaunu)
		destroyElement (finish)
		destroyElement (blip)
		takeWeapon(thePlayer, 9, 999999,true)
		--removeEventHandlers
		removeEventHandler ("onTrailerDetach", getRootElement(), trailerDetach)
		removeEventHandler ("onVehicleExit", getRootElement(), vehicleExit)
		removeEventHandler ("onPlayerQuit", getRootElement(), onQuit)
		setTimer(restartResource, 80000, 1, getThisResource())
	else
		return false
	end
end
addEventHandler ("onResourceStart", getResourceRootElement(getThisResource()), startScript)


function CriarVeiculosComData ()
VeiculosComData = {
createVehicle ( 605, -1474.249, 2635.788, 55.836, 0, 0, 0 ),
}

for i, veh in ipairs(VeiculosComData) do
--setElementData ( veh, "Every" )
setVehicleDamageProof(veh,true)
setVehicleColor( veh, 0, 0, 0 )
setVehiclePlateText ( veh, "RPGAMING" )
--addEventHandler("onVehicleStartEnter", veh, VerificarEmprego )
local tx, ty, tz = getElementPosition(veh)
local rx, ry, rz = getElementRotation(veh)
setVehicleRespawnPosition(veh, tx, ty, tz, rx, ry, rz)
end
end
addEventHandler("onResourceStart", resourceRoot, CriarVeiculosComData )

--[[function VerificarEmprego (thePlayer, seat)
local Jogador = getElementData(thePlayer, "Emprego" )
if seat == 0 then
    if Jogador == "Prostituta" then
	else
    cancelEvent()
    exports.emp_infobox:addNotification(thePlay"info",er, "Esse Veiculo é Exclusivo das Primas!", "error")
    end
  end
end
]]
function infoJob (source)
	local Encaminhamento = getElementData ( source, "Emprego" )
	if Encaminhamento == "Lenhador" then
		if isElementVisibleTo (blipJob2, source) then
			exports.YM_DxMessages:addBox(source, "[Lenhador] Você desmarcou o seu Trabalho do GPS!", "info")
			setElementVisibleTo(blipJob2, source, false)
		elseif isElementVisibleTo (blipJob2, source) == false then
			exports.YM_DxMessages:addBox(source, "[Lenhador] Você marcou o seu Trabalho do GPS!", "success")
			setElementVisibleTo(blipJob2, source, true)
		end
	end
end
addCommandHandler("infos", infoJob)
--------------------------------------------------------------------
--[[
local rElement = getRootElement() 
  
function respawnVehicles(player, seconds)
    for i, veh in ipairs(VeiculosComData) do
        if isEmpty( veh ) then 
                respawnVehicle ( veh ) 
            end 
        end 
    end
setTimer(respawnVehicles, 8000,0)

function isEmpty( vehicle ) 
    local passengers = getVehicleMaxPassengers( vehicle ) 
    if type( passengers ) == 'number' then 
        for seat = 0, passengers do 
            if getVehicleOccupant( vehicle, seat ) then 
                return false 
            end 
        end 
    end 
    return true 
end
]]
--------------------------------------------------------------------

