class_name Files

static func  file_save(path : String , data : Dictionary) -> void :
	if not FileAccess.file_exists(path):
		var new_file = FileAccess.open(path,FileAccess.WRITE)
		if new_file:
			new_file.close()
	
	var file := FileAccess.open(path,FileAccess.READ_WRITE)
	if file:
		file.seek_end()
		file.store_line(JSON.stringify(data))
		file.close()

static func file_reset(path : String) -> void:
	var file := FileAccess.open(path,FileAccess.WRITE)
	if file:
		file.close()

static func file_load(path : String):
	var file := FileAccess.open(path,FileAccess.READ)
	while file.get_position() < file.get_length():
		var line = file.get_line()
		if line != "":
			var dict = JSON.parse_string(line)
			print(dict)
	file.close()

static func file_exist(path : String , title : String, value : String) -> bool :
	if not FileAccess.file_exists(path):
		return false
	var file = FileAccess.open(path,FileAccess.READ)
	if not file:
		return false
	while not file.eof_reached():
		var line = file.get_line().strip_edges()
		if line.is_empty():
			continue
		var parsed_data = JSON.parse_string(line)
		if typeof(parsed_data) == TYPE_DICTIONARY and parsed_data.has(title):
			if parsed_data[title] == value:
				file.close()
				return true
	file.close()
	return false
