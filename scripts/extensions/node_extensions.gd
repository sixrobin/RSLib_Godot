class_name NodeExtensions


static func get_first_child_of_type(_node: Node, _type: Variant) -> Variant:
	for child in _node.get_children():
		if is_instance_of(child, _type):
			return child
	
	return null


static func get_children_of_type(_node: Node, _type: Variant, _recursive: bool = true) -> Array:
	var result: Array = []
	for child in _node.get_children():
		if is_instance_of(child, _type):
			result.append(child)

		if _recursive:
			result.append_array(get_children_of_type(child, _type))

	return result


#public static T[] GetChildrenOfType<T>(this Node node, Func<Node, bool> condition, bool recursive = true)
#{
	#List<T> result = new();
	#foreach (Node child in node.GetChildren())
	#{
		#if (child is T typedChild && condition.Invoke(child))
			#result.Add(typedChild);
#
		#if (recursive)
			#result.AddRange(child.GetChildrenOfType<T>());
	#}
#
	#return result.ToArray();
#}


#public static T GetFirstParentOfType<T>(this Node node)
	#Node result = node;
#
	#do
	#{
		#if (!GodotObject.IsInstanceValid(result))
			#return default;
		#
		#result = result.GetParent();
	#}
	#while (result != null && result is not T);
#
	#return result is T resultCast ? resultCast : default;


static func queue_free_children(_node: Node) -> void:
	for child in _node.get_children():
		child.queue_free()


static func free_children(_node: Node) -> void:
	for child in _node.get_children():
		child.free()


static func remove_children(_node: Node) -> void:
	for child in _node.get_children():
		_node.remove_child(child)


static func unparent(_node: Node) -> void:
	var parent: Node = _node.get_parent()
	if parent != null:
		parent.remove_child(_node)


static func move_sibling_up(_node: Node) -> void:
	var parent: Node = _node.get_parent()
	if parent != null:
		parent.move_child(_node, _node.get_index() - 1)


static func move_sibling_down(_node: Node) -> void:
	var parent: Node = _node.get_parent()
	if parent != null:
		parent.move_child(_node, _node.get_index() + 1)


#public static bool TryGetNode(this Node node, string nodePath, out Node result)
	#result = node.GetNodeOrNull(nodePath);
	#return result != null;


#public static bool TryGetNode<T>(this Node node, string nodePath, out T result) where T : Node
	#result = node.GetNodeOrNull<T>(nodePath);
	#return result != null;
