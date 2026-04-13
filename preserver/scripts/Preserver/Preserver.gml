function Preserver() constructor {
	
	static path = ""
	
	static data = undefined 
	static model = PreserverModel
	
	static time_source = -1 
	static time_cooldown = 60
	
	static has_autosave = false 
	
	static init = function() {
		static is_called = false 
		if(is_called) {
			return 
		}
		is_called = true 
		
		time_source = time_source_create(time_source_game, time_cooldown, time_source_units_frames, time_source_callback)
		time_source_start(time_source)
	}
	
	static time_source_callback = function() {
		time_source_reset(Preserver.time_source)
		Preserver.loop()
		time_source_start(Preserver.time_source)
	}
	
	static loop = function() {
		if(has_autosave) {
			Preserver.save()
			show_debug_message("save")
		}
	}
	
	static save = function() {
		if(data == undefined) {
			return false 
		} 
		
		json_save(data, path) 
		return true 
	}
	
	static load = function() {
		if(!file_exists(path)) { 
			return false 
		} 
		
		data = json_load(path)
		return true 
	}
	
	static smart_load = function() {
		if(!Preserver.load()) {
			data = new Preserver.model() 
			return 0
		}
		return 1 
	} 
}
new Preserver() 
Preserver.init() 