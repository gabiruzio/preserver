///@func json_load(filename)
function json_load(_filename) {
    var _buffer = buffer_load(_filename); 
	var _struct;
	if !(buffer_exists(_buffer)) {
		show_error(string("JSON Load - File named \"{0}\" not found.\n", _filename), true)
	}
    var _string = buffer_read(_buffer, buffer_string);
	
	try {
		_struct = json_parse(_string);
	} catch(error) {
		try {
			_struct = json_parse(base64_decode(_string));
		} catch(error) {
			show_error(string("JSON Load - File named \"{0}\" could not be read.\n", _filename), true);
		}
	}
    
    buffer_delete(_buffer);
    return _struct;
}