class_name ControllerUINavigationUtils


static func init_grid_container_navigation(_grid: GridContainer, _reset_before: bool) -> void:
    pass
# 		Control[] controls = grid.GetChildren().Where(o => !o.IsQueuedForDeletion()).Cast<Control>().ToArray();
# 
# 		int columns = grid.Columns;
# 		int rows = Mathf.CeilToInt(controls.Length / (float)columns);
# 
# 		if (resetBefore)
# 			 foreach (Control control in controls)
# 				  control.DisableNeighboursFocus();
# 
# 		for (int i = 0; i < controls.Length; ++i)
# 		{
# 			 Control current = controls[i];
# 			 bool left = i % columns == 0;
# 			 bool right = (i + 1) % columns == 0;
# 			 bool top = i < columns;
# 			 bool bottom = i >= controls.Length - columns;
# 
# 			 if (columns > 1)
# 			 {
# 				  if (!left)
# 						current.FocusNeighborLeft = new NodePath($"../{controls[i - 1].Name}");
# 
# 				  if (!right && i + 1 < controls.Length)
# 						current.FocusNeighborRight = new NodePath($"../{controls[i + 1].Name}");
# 			 }
# 
# 			 if (rows > 1)
# 			 {
# 				  if (!top)
# 						current.FocusNeighborTop = new NodePath($"../{controls[i - columns].Name}");
# 
# 				  if (!bottom && i + columns < controls.Length)
# 						current.FocusNeighborBottom = new NodePath($"../{controls[i + columns].Name}");
# 			 }
# 		}


static func init_vbox_container_navigation(_box: VBoxContainer, _reset_before: bool) -> void:
    pass
# 		List<Control> controls = box.GetChildren().Where(o => !o.IsQueuedForDeletion()).Cast<Control>().ToList();
# 		InitVerticalNavigation(controls, resetBefore);


static func init_hbox_container_navigation(_box: VBoxContainer, _reset_before: bool) -> void:
    pass
# 		List<Control> controls = box.GetChildren().Where(o => !o.IsQueuedForDeletion()).Cast<Control>().ToList();
# 		InitHorizontalNavigation(controls, resetBefore);


static func init_vertical_navigation(_controls: Array[Control], _reset_before: bool) -> void:
    pass
# 		if (resetBefore)
# 			 foreach (Control control in controls)
# 				  control.DisableNeighboursFocus();
# 		
# 		for (int i = 0; i < controls.Count; ++i)
# 		{
# 			 Control current = controls[i];
# 
# 			 if (i > 0)
# 				  current.FocusNeighborTop = current.GetPathTo(controls[i - 1]);
# 
# 			 if (i < controls.Count - 1)
# 				  current.FocusNeighborBottom = current.GetPathTo(controls[i + 1]);
# 		}


static func init_horizontal_navigation(_controls: Array[Control], _reset_before: bool) -> void:
    pass
# 		if (resetBefore)
# 			 foreach (Control control in controls)
# 				  control.DisableNeighboursFocus();
# 
# 		for (int i = 0; i < controls.Count; ++i)
# 		{
# 			 Control current = controls[i];
# 
# 			 if (i > 0)
# 				  current.FocusNeighborLeft = current.GetPathTo(controls[i - 1]);
# 
# 			 if (i < controls.Count - 1)
# 				  current.FocusNeighborRight = current.GetPathTo(controls[i + 1]);
# 		}


#   public static void GrabFocusIf(this Control control, bool condition)
# 		if (condition)
# 			 control.GrabFocus();