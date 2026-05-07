local states = {}

function setVisible(visible)
	if not visible then
		Fuelmeter.setVisible(false)		
	else
		Fuelmeter.setVisible(true)		
	end
end

function setFuelmeterVisible(...)
	return Fuelmeter.setVisible(...)
end