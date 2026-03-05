switch (button_id)
{
	case 0:// Back
		layer_set_visible("SettingLayer", false);
	break;
	
	case 1://controls
		layer_set_visible("ControlLayer", true);
	break;
	
	case 2://controls back
		layer_set_visible("ControlLayer", false);
	
}