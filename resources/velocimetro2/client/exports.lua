local states = {}

function setVisible(visible)
	if not visible then
		Speedometer.setVisible(false)		
	else
		Speedometer.setVisible(true)		
	end
end

function setSpeedometerVisible(...)
	return Speedometer.setVisible(...)
end