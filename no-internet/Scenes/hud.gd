extends CanvasLayer

func StartTextVisibility():
	if $StartLabel.visible == true:
		$StartLabel.visible = false
	else:
		$StartLabel.visible = true
