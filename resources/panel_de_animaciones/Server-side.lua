local arma = 10
local guardachuva = 15
local caixaferramentas = 12
local estepe = 14





anim = {}

function anim.fuck()
setPedAnimation(source, "DEALER", "shop_pay", 0, true, false, false)
	setTimer ( setPedAnimationProgress, 100, 1, source, "shop_pay", 1.20)
	setTimer ( setPedAnimationSpeed, 1500, 1, source, "shop_pay", 0)
	
		giveWeapon(source, arma, 1)
		if (getPedWeapon(source) == 0) then
		setPedWeaponSlot(source, 10)
		setElementData(source, "Mirando", true)
	else
		setElementData(source, "Mirando", false)
	end
	

end
addEvent("anim.fuck", true)
addEventHandler("anim.fuck", root, anim.fuck)

function anim.chat()
	setPedAnimation(source, "COP_AMBIENT", "Coplook_loop", 0, true, false, false)
	setTimer ( setPedAnimationProgress, 100, 1, source, "Coplook_loop", 1.16)
	setTimer ( setPedAnimationSpeed, 1500, 1, source, "Coplook_loop", 0)
        takeWeapon(source, 15)
        takeWeapon(source, 10)		
		takeWeapon(source, 12)	
        takeWeapon(source, 14)
		
end
addEvent("anim.chat", true)
addEventHandler("anim.chat", root, anim.chat)

function anim.smoke()
	setPedWalkingStyle ( source, 54 ) 
        setElementData( source, "walking_style_hackk", 54 )
		giveWeapon(source, caixaferramentas, 1)
		if (getPedWeapon(source) == 0) then
		setPedWeaponSlot(source, 10)
		setElementData(source, "Mirando", true)
	else
		setElementData(source, "Mirando", false)
	end
	setPedAnimation ( source, false )
end
addEvent("anim.smoke", true)
addEventHandler("anim.smoke", root, anim.smoke)

function anim.sexy()
	setPedWalkingStyle ( source,57 ) 
        setElementData( source, "walking_style_hack", 57 ) 
		giveWeapon(source, estepe, 1)
		if (getPedWeapon(source) == 0) then
		setPedWeaponSlot(source, 10)
		setElementData(source, "Mirando", true)
	else
		setElementData(source, "Mirando", false)
	end
	
end
addEvent("anim.sexy", true)
addEventHandler("anim.sexy", root, anim.sexy)

function anim.dance()
	setPedWalkingStyle ( source,57 ) 
        setElementData( source, "walking_style_hack", 57 ) 
		giveWeapon(source, guardachuva, 1)
		if (getPedWeapon(source) == 0) then
		setPedWeaponSlot(source, 10)
		setElementData(source, "Mirando", true)
	else
		setElementData(source, "Mirando", false)
	end
	setPedAnimation ( source, false )
end
addEvent("anim.dance", true)
addEventHandler("anim.dance", root, anim.dance)

function anim.espere()
	setPedWalkingStyle ( source, 54 )
	setPedAnimation( source, "ped", "cower", -1, true, false, true, false)
end
addEvent("anim.espere", true)
addEventHandler("anim.espere", root, anim.espere)

function anim.sentar()
	setPedWalkingStyle ( source, 54 )
	setPedAnimation( source, "ped", "SEAT_idle", -1, true, false, false )
	setElementData(source, "deitado", true)
end
addEvent("anim.sentar", true)
addEventHandler("anim.sentar", root, anim.sentar)










function anim.handsup()
	setPedAnimation(source, "GHANDS", "gsign1", 0, true, false, false)
	setTimer ( setPedAnimationProgress, 100, 1, source, "gsign1", 1.16)
	setTimer ( setPedAnimationSpeed, 1500, 1, source, "gsign1", 0) 
         
		 takeWeapon(source, 15)
        takeWeapon(source, 10)		
		takeWeapon(source, 12)	
		takeWeapon(source, 14)
		
end
addEvent("anim.handsup", true)
addEventHandler("anim.handsup", root, anim.handsup)

function anim.smile()
	setPedAnimation(source)
setPedWalkingStyle ( source, 54 )
	setPedAnimation( source, "wuzi", "cs_dead_guy", -1, true, false, true, false )
end
addEvent("anim.smile", true)
addEventHandler("anim.smile", root, anim.smile)

function anim.cancel()
	setTimer ( setPedAnimation, 100, 1, source,  "GHANDS", "gsign1", 5000, false, false, false)
		setTimer ( setPedAnimation, 250, 1, source, nil)
	setPedWalkingStyle ( source, 54 ) 
        setElementData( source, "walking_style_hackkk", 54 )
        takeWeapon(source, 15)
        takeWeapon(source, 10)		
		takeWeapon(source, 12)	
		takeWeapon(source, 14)
end
addEvent("anim.cancel", true)
addEventHandler("anim.cancel", root, anim.cancel)
