
///@func json_save(data, filename, [encoded])
function json_save(_struct, _filename, encoded = false) {
	var _buffer;
    var _string = json_stringify(_struct); 
	//show_message(_string)
	
	if(file_exists(_filename)) {
		file_delete(_filename)
	}
	
	var _file = file_text_open_write(_filename)
	file_text_write_string(_file, _string)
	file_text_close(_file)
   /* if (encoded) {
        var _b64 = base64_encode(_string);
        _buffer = buffer_create(string_byte_length(_b64)+1, buffer_fixed, 1);
        buffer_write(_buffer, buffer_string, _b64);
    } else {
        _buffer = buffer_create(string_byte_length(_string)+1, buffer_fixed, 1);
        buffer_write(_buffer, buffer_string, _string);
		buffer_resize(_buffer, string_byte_length(_string)+1)
    } 
    buffer_save(_buffer, _filename);
    buffer_delete(_buffer);*/
}
