extends SceneTree
# Headless relay server for online matches (Render: Web Service with the PORT variable).
# Run: godot --headless -s relay_server.gd

func _init():
	var holder := Node.new()
	holder.name = "NetRelay"
	holder.set_script(load("res://net_relay.gd"))
	root.add_child(holder)
	await process_frame
	var port := 8080
	var env := OS.get_environment("PORT")
	if env != "":
		port = int(env)
	var err: int = holder.call("serve", port)
	print("relay listening on port ", port, " err ", err)
