
--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==Eventos--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==Eventos--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-






----------------retirar LEITE------------------------------------------------------------------	
leite1 = createMarker (-1125.10437, -1081.86169, 128.5, "cylinder", 1.0, 0, 255, 111, 170 )		
leite2 = createMarker (-1126.06311, -1089.54285, 128.5, "cylinder", 1.0, 0, 255, 111, 170 )		
leite3 = createMarker (-1129.42407, -1081.75476, 128.5, "cylinder", 1.0, 0, 255, 111, 170 )		
leite4 = createMarker (-1130.22668, -1089.43628, 128.5, "cylinder", 1.0, 0, 255, 111, 170 )	

leite5 = createMarker (-1133.72131, -1081.62231, 128.5, "cylinder", 1.0, 0, 255, 111, 170 )	

leite6 = createMarker (-1134.42883, -1089.14734, 128.5, "cylinder", 1.0, 0, 255, 111, 170 )	

venderleite = createMarker (1317.935546875, -898.1044921875, 39.578125, "cylinder", 1.0, 0, 255, 111, 170 )	
--blipJob = createBlipAttachedTo (leite1,)

			   			   
setElementVisibleTo(leite1, root, false) 
setElementVisibleTo(leite2, root, false) 
setElementVisibleTo(leite3, root, false) 
setElementVisibleTo(leite4, root, false) 
setElementVisibleTo(leite5, root, false) 
setElementVisibleTo(leite6, root, false) 
setElementVisibleTo(venderleite, root, false) 


vaca1 = {} -- Tabela vazia
vaca2 = {} -- Tabela vazia
vaca3 = {} -- Tabela vazia
vaca4 = {} -- Tabela vazia
vaca5 = {} -- Tabela vazia
vaca6 = {} -- Tabela vazia
vaca7 = {} -- Tabela vazia
vaca8 = {} -- Tabela vazia
vaca9 = {} -- Tabela vazia
vaca10 = {} -- Tabela vazia

--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==Mensagens MARKER--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-
function msgmarker(source)
	if getElementData(source, "Leiteiro") == true and isElementVisibleTo(leite1, source) then
		exports.YM_DxMessages:addBox(source, " Digite /retirarleite para retirar leite da vaca", "info")
	end
end
addEventHandler("onMarkerHit", leite1, msgmarker)


function msgmarker2(source)
	if getElementData(source, "Leiteiro") == true and isElementVisibleTo(leite2, source) then
		exports.YM_DxMessages:addBox(source, " Digite /retirarleite para retirar leite da vaca", "info")
	end
end
addEventHandler("onMarkerHit", leite2, msgmarker2)


function msgmarker3(source)
	if getElementData(source, "Leiteiro") == true and isElementVisibleTo(leite3, source) then
	
		exports.YM_DxMessages:addBox(source, " Digite /retirarleite para retirar leite da vaca", "info")
	end
end
addEventHandler("onMarkerHit", leite3, msgmarker3)



function msgmarker4(source)
	if getElementData(source, "Leiteiro") == true and isElementVisibleTo(leite4, source) then
	
		exports.YM_DxMessages:addBox(source, " Digite /retirarleite para retirar leite da vaca", "info")
	end
end
addEventHandler("onMarkerHit", leite4, msgmarker4)


function msgmarker5(source)
	if getElementData(source, "Leiteiro") == true and isElementVisibleTo(leite5, source) then
	
		exports.YM_DxMessages:addBox(source, " Digite /retirarleite para retirar leite da vaca", "info")
	end
end
addEventHandler("onMarkerHit", leite5, msgmarker5)


function msgmarker6(source)
	if getElementData(source, "Leiteiro") == true and isElementVisibleTo(leite6, source) then
	
	exports.YM_DxMessages:addBox(source, " Digite /retirarleite para retirar leite da vaca", "info")
	end
end
addEventHandler("onMarkerHit", leite6, msgmarker6)

function msgmarker7(source)
	if getElementData(source, "Leiteiro") == true and isElementVisibleTo(venderleite, source) then
	
		exports.YM_DxMessages:addBox(source, " Digite /venderleite para vender os leite na padaria", "info")
	end
end
addEventHandler("onMarkerHit", venderleite, msgmarker7)





--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-=COLETAR 01 -==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==- 
 function coletar01(source)
	if getElementData(source, "Leiteiro", true) then
         if isElementWithinMarker(source, leite1) and isElementVisibleTo(leite1, source) then  
               	setElementVisibleTo(leite1, source, false)

setElementVisibleTo(BlipTrabalho, source,false)
toggleAllControls (source, false)
             				       
                setElementPosition(source,-1125.10437, -1081.86169, 129.25536)	
				exports.YM_DxMessages:addBox(source, "[fazendeiro] voce esta retirando leite da vaca", "info")	
					 
					setPedAnimation(source,"bomber", "BOM_Plant_Loop", 30000, true, false, false, false)
					vaca1[source] = createObject (2243, -1126.0999755859, -1081.8000488281, 128.30000305176)
					
		
	

		setTimer( function ()	

			destroyElement(vaca1[source])
	 
		exports.YM_DxMessages:addBox(source, "[fazendeiro] voce retirou 1 galao de leite 10 litros", "success")
	    setElementVisibleTo(leite2, source, true)
		toggleAllControls (source, true)
		end, 30000, 1) 		
					                   				                        	
                		triggerClientEvent(source, "som", source)	
                     
	end 
			
 end
 end
 addCommandHandler("retirarleite",coletar01)
 
 ------------------COLETAR 02--------------------
  function coletar02(source)
	if getElementData(source, "Leiteiro", true) then
         if isElementWithinMarker(source, leite2) and isElementVisibleTo(leite2, source) then  
               	setElementVisibleTo(leite2, source, false)
              toggleAllControls (source, false)
             				       
                setElementPosition(source,-1126.06311, -1089.54285, 129.25536)	
				exports.YM_DxMessages:addBox(source, "[fazendeiro] voce esta retirando leite da vaca", "info")	
					 
					setPedAnimation(source,"bomber", "BOM_Plant_Loop", 30000, true, false, false, false)
					vaca2[source] = createObject (2243, -1126.8000488281, -1089.5, 128.30000305176)
					
					
					
 

	

		setTimer( function ()	

			destroyElement(vaca2[source])
	 
		exports.YM_DxMessages:addBox(source, "[fazendeiro] voce retirou 1 galao de leite 10 litros", "success")
	    setElementVisibleTo(leite3, source, true)
		toggleAllControls (source, true)
		end, 30000, 1) 		
			
     
				                   
				        
                      	triggerClientEvent(source, "som", source)	
        
    end 
			
				 end
 end
 addCommandHandler("retirarleite",coletar02)
 
 -----------------coletar 3
   function coletar03(source)
	if getElementData(source, "Leiteiro", true) then
         if isElementWithinMarker(source, leite3) and isElementVisibleTo(leite3, source) then  
               	setElementVisibleTo(leite3, source, false)
                            toggleAllControls (source, false)
             				       
                setElementPosition(source,-1129.42407, -1081.75476, 129.25536)	
				exports.YM_DxMessages:addBox(source, "[fazendeiro] voce esta retirando leite da vaca", "info")	
					 
					setPedAnimation(source,"bomber", "BOM_Plant_Loop", 30000, true, false, false, false)
					vaca3[source] = createObject (2243, -1130.3000488281, -1081.6999511719, 128.30000305176)
					
					
					
 

	

		setTimer( function ()	

			destroyElement(vaca3[source])
	 
		exports.YM_DxMessages:addBox(source, "[fazendeiro] voce retirou 1 galao de leite 10 litros", "success")
	    setElementVisibleTo(leite4, source, true)
		toggleAllControls (source, true)
		end, 30000, 1) 		
			
           
				                   
				        
                    	
                		triggerClientEvent(source, "som", source)	
                
	end 
			
				 end
 end
 addCommandHandler("retirarleite",coletar03)
 
 ----------------------coletar 4
 
   function coletar04(source)
	if getElementData(source, "Leiteiro", true) then
         if isElementWithinMarker(source, leite4) and isElementVisibleTo(leite4, source) then  	
               	setElementVisibleTo(leite4, source, false)
                                           toggleAllControls (source, false)
             				       
                setElementPosition(source,-1130.22668, -1089.43628, 129.25536)	
				exports.YM_DxMessages:addBox(source, "[fazendeiro] voce esta retirando leite da vaca", "info")	
					 
					setPedAnimation(source,"bomber", "BOM_Plant_Loop", 30000, true, false, false, false)
					vaca4[source] = createObject (2243, -1131, -1089.4000244141, 128.30000305176)
					
					
					

	

		setTimer( function ()	

			destroyElement(vaca4[source])
	 
		exports.YM_DxMessages:addBox(source, "[fazendeiro] voce retirou 1 galao de leite 10 litros", "success")
	    setElementVisibleTo(leite5, source, true)
		toggleAllControls (source, true)
		end, 30000, 1) 		
			
             
				                   
				        
              	
                		triggerClientEvent(source, "som", source)	
                     
       
	end 
				 end
 end
 addCommandHandler("retirarleite",coletar04)
 
 
 
 
 
  ----------------------coletar 4
 
   function coletar05(source)
	if getElementData(source, "Leiteiro", true) then
         if isElementWithinMarker(source, leite5) and isElementVisibleTo(leite5, source) then  
               	setElementVisibleTo(leite5, source, false)
                                           toggleAllControls (source, false)
             				       
                setElementPosition(source,-1133.72131, -1081.62231, 129.25536)	
				exports.YM_DxMessages:addBox(source, "[fazendeiro] voce esta retirando leite da vaca", "info")	
					 
					setPedAnimation(source,"bomber", "BOM_Plant_Loop", 30000, true, false, false, false)
					vaca5[source] = createObject (2243, -1134.3000488281, -1081.5999755859, 128.30000305176)
					
					
					

	

		setTimer( function ()	

			destroyElement(vaca5[source])
	 
		exports.YM_DxMessages:addBox(source, "[fazendeiro] voce retirou 1 galao de leite 10 litros", "success")
	    setElementVisibleTo(leite6, source, true)
		toggleAllControls (source, true)
		exports.YM_DxMessages:addBox(source, "[fazendeiro] Tire o Leite Da Ultima Vaca e vai Para Cidade!!!", "info")
	    		
		end, 30000, 1) 		
			
     	
                		triggerClientEvent(source, "som", source)	
	end 
             
			
				 end
 end
 addCommandHandler("retirarleite",coletar05)
 
 
 
   function coletar06(source)
	if getElementData(source, "Leiteiro", true) then
         if isElementWithinMarker(source, leite6) and isElementVisibleTo(leite6, source) then  
               	setElementVisibleTo(leite6, source, false)
                                           toggleAllControls (source, false)
             				       
                setElementPosition(source,-1134.42883, -1089.14734, 129.25536)	
				exports.YM_DxMessages:addBox(source, "[fazendeiro] voce esta retirando leite da vaca", "info")	
					 
					setPedAnimation(source,"bomber", "BOM_Plant_Loop", 30000, true, false, false, false)
					vaca6[source] = createObject (2243, -1135, -1089.1999511719, 128.30000305176)
					
					
					

	

		setTimer( function ()	

			destroyElement(vaca6[source])
	 
		exports.YM_DxMessages:addBox(source, "[fazendeiro] voce retirou ultimo galao de leite", "success")
		exports.YM_DxMessages:addBox(source, "[fazendeiro]  vai para a cidade vender os galao de leite retirado na padaria", "info")					         
	    setElementVisibleTo(venderleite, source, true)
		toggleAllControls (source, true)	
		setElementVisibleTo(cam, source,true)
	
		end, 30000, 1) 	


setTimer( function ()		
setElementVisibleTo(padaria, source,true)
setElementVisibleTo(cam, source,false)
	end, 40000, 1) 	
			
          
                		triggerClientEvent(source, "som", source)	
          
end 
			
				 end
 end
 addCommandHandler("retirarleite",coletar06)
 ---------venderleite---------------------------------

  function venderleiteia(source)
		if isElementWithinMarker(source, venderleite) and isElementVisibleTo(venderleite, source) then  
			local Encaminhamento = getElementData ( source, "Emprego" )
			if Encaminhamento == "Leiteiro" then
				setElementData(source, "Leiteiro", true)
				setElementVisibleTo(venderleite, source, false)
				toggleAllControls (source, false)
        		setElementVisibleTo(padaria, source,false)
                setElementPosition(source, 1315.36487, -898.52490, 39.57813)
				--setElementVisibleTo(blip1, source, false)
				setPedAnimation(source,"CASINO", "Slot_bet_02", 30000, true, false, false, false)      					
                exports.YM_DxMessages:addBox(source, "[fazendeiro] Voce esta vendendo os leite para a padaria aguarde", "info")					         		                      
		        setTimer( function ()
			    exports.YM_DxMessages:addBox(source, "[fazendeiro] Voce vendeu 60 Litros de leite de vaca para a padaria e recebeu 5200$ Reais", "success")	
                exports.YM_DxMessages:addBox(source, "[fazendeiro] digite /sairemprego e inicie novamente na fazenda para trabalhar de novo", "info")						 
    	        toggleAllControls (source, true)
				local money = getPlayerMoney(source)
				setPlayerMoney(source, 5200+money)
				end,30000,1)	
			else 
				exports.YM_DxMessages:addBox(source, "[ERROR] Você Precisa Ser Encaminhado Da Agencia De Empregos", "error")
			end 
		end 
end
addCommandHandler("venderleite",venderleiteia)

 
 
vaqueiro = createMarker(-1061.0712890625, -1195.4013671875, 129.71917724609,"cylinder", 1.2, 0 ,0 ,0, 0) --MARKER INICIAR TRABALHO
blipJob = createBlipAttachedTo (vaqueiro, 56)
setElementVisibleTo (blipJob, root, false)

BlipTrabalho = createBlip ( -1125.50671, -1102.17920, 129.21875, 0, 0, 255, 0, 0, 255,0 , 99999 ) ---blip inicio trabalho
setElementVisibleTo(BlipTrabalho, root, false)
setBlipVisibleDistance(BlipTrabalho, 99999)

padaria = createBlip (1317.935546875, -898.1044921875, 39.578125, 41, 0, 255, 0, 0, 255,0 , 200 )--blip venderleiteia
setElementVisibleTo(padaria, root, false)
setBlipVisibleDistance(padaria, 99999)

cam = createBlip ( -1162.45569, -1089.38159, 129.19217, 0, 0, 255, 0, 0, 255,0 , 200 )--blip venderleiteia
setElementVisibleTo(cam, root, false)
setBlipVisibleDistance(cam, 99999)

local levelnecessario = 17 --- MUDAR AQUI LEVE PARA EMPREGO
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function vaqueirotrabalhar ( source, cmd )
triggerEvent("RemoverBlip",source)
local Encaminhamento = getElementData ( source, "Emprego" )
if Encaminhamento == "Leiteiro" then
if not isElementWithinMarker(source, vaqueiro) then return end
local level = getElementData(source,"Level") or 0
if not (level>= 17) then exports.YM_DxMessages:addBox(source, "[ERROR] Voce precisa do Level " ..levelnecessario.. " para começar esse emprego", "error") return end
------MUDAR AQUI 0)---
setElementVisibleTo(BlipTrabalho, source,true)
setElementVisibleTo(leite1, source, true)
setElementData(source, "Leiteiro", true) --
exports.YM_DxMessages:addBox(source, "[fazendeiro] Voce começou trabalhar de fazendeiro vai para a bolinha amarela onde estao as vacas para retirar leite", "info")
					
else
exports.YM_DxMessages:addBox(source, "[ERROR] Você Precisa Ser Encaminhado Da Agencia De Empregos", "error")
end
end
addCommandHandler("trabalhar", vaqueirotrabalhar)

-------------------------------------------------------------------------------------------------------
function Hitarvaqueiro ( source )
if getElementData(source, "Leiteiro", true) then
exports.YM_DxMessages:addBox(source, "/trabalhar Para iniciar o emprego de fazendeiro e vender leite", "info")
--outputChatBox( "/sairemprego Para sair do emprego",source,255,255,255,true)
exports.YM_DxMessages:addBox(source, "/sairemprego Para sair do emprego,  /emprego Para ver os comando do emprego", "info")
--outputChatBox( "/emprego Para ver os comando do emprego",source,255,255,255,true)
else

--exports.emp_infobox:addNotification(source, "/trabalhar Para iniciar o emprego de fazendeiro e vender leite", "info")
end
end
addEventHandler("onMarkerHit", vaqueiro, Hitarvaqueiro)


------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
function Empregovaca ( source )
if getElementData(source, "Leiteiro", true) then
--outputChatBox( "/retirarleite Para retirar leite das vaca",source,255,255,255,true)
exports.YM_DxMessages:addBox(source, "/retirarleite Para retirar leite das vacas,  /venderleite Para vende leite das vacas", "info")
--outputChatBox( "/venderleite Para vende leite das vaca",source,255,255,255,true)


				 end 
				  end
addCommandHandler("emprego", Empregovaca )

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

function Sair ( source )
	if getElementData(source, "Leiteiro") == true then
		setElementData(source, "Leiteiro", false)
		setElementData(source, "Encaminhamento", false)
		exports.YM_DxMessages:addBox(source, "[fazendeiro] Voce saiu do emprego de fazendeiro de vender leite", "info")

		
setElementVisibleTo(leite2, source, false)
setElementVisibleTo(leite1, source, false)
setElementVisibleTo(leite3, source, false)
setElementVisibleTo(leite4, source, false)
setElementVisibleTo(padaria, source, false)
setElementVisibleTo(leite5, source, false)
setElementVisibleTo(leite6, source, false)
setElementVisibleTo(venderleite, source, false)
setElementVisibleTo(cam, source, false)
		setElementVisibleTo(BlipTrabalho, source,false)	
																		

		


	end 
end
addCommandHandler("sairemprego", Sair)


------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------



--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==Iniciar Mod--==-==-==-==-==-==-==-==-==-==-==-==-==-==-==-==- 


function pickup () 

objects = {                                  

{-1061.0712890625, -1195.4013671875, 129.71917724609},
} --


for i, pos in ipairs(objects) do
local ob = createObject(1210, unpack(objects[i]))
setObjectScale(ob, 2)
setElementCollisionsEnabled(ob, false)
local x, y, z = getElementPosition(ob)
setTimer(moveObject, 2000, 0, ob, 2000, x, y, z, 0, 0, 360)
end 



colvaqueiro = createColSphere(-1061.0712890625, -1195.4013671875, 129.71917724609, 1)
end
addEventHandler("onResourceStart", resourceRoot, pickup)

function infoJob (source)
	local Encaminhamento = getElementData ( source, "Emprego" )
	if Encaminhamento == "Leiteiro" then
		if isElementVisibleTo (blipJob, source) then
			exports.YM_DxMessages:addBox(source, "[Leiteiro] Você desmarcou seu trabalho do GPS!", "success")
			setElementVisibleTo (blipJob, source, false)
		elseif isElementVisibleTo (blipJob, source) == false then
			exports.YM_DxMessages:addBox(source, "[Leiteiro] Você marcou seu trabalho no GPS!", "info")
			setElementVisibleTo (blipJob, source, true)
		end
	end
end
addCommandHandler("infos", infoJob)