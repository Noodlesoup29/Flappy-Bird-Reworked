// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function saveGame() {
	
	var struct_ = {
		highScore_: global.highscore,
		flyHigh_: global.flyBirdHighScore,
		champions_: global.gotChamp
	}
	
	var string_ = json_stringify(struct_);
	var file = file_text_open_write("poultry1.save");
	file_text_write_string(file, string_);
	file_text_close(file);
	
}

function loadGame() {
	
	if file_exists("poultry1.save") {
		
		var file = file_text_open_read("poultry1.save");
		var json_ = file_text_read_string(file);
		var struct_ = json_parse(json_);
		
		global.highscore = loadItem(struct_, "highScore_", 0);
		global.flyBirdHighScore = loadItem(struct_, "flyHigh_", 0);
		global.gotChamp = loadItem(struct_, "champions_", false);
		
		file_text_close(file);
		
	}
	
}

function loadItem(obj_, var_, resetValue_) {
	
	if variable_instance_exists(obj_,var_) {
		if is_struct(obj_) {
			return obj_[$ var_];	
		} else {
			return obj_.var_;
		}
	} else {
		return resetValue_;
	}
	
}