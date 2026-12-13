function save_settings()
{
	ini_open("options.ini")
	ini_write_real("audio", "mastervolume", global.mastervolume)
	ini_write_real("audio", "sfxvolume", global.musicvolume)
	ini_write_real("audio", "musicvolume", global.sfxvolume)
	ini_write_real("video", "fullscreen", global.fullscreen)
	ini_close()
}

function load_settings()
{
	ini_open("options.ini")
	global.mastervolume = ini_read_real("audio","mastervolume",1)
	global.musicvolume = ini_read_real("audio","musicvolume",1)
	global.sfxvolume = ini_read_real("audio","sfxvolume",1)
	global.fullscreen = ini_read_real("video","fullscreen",0)
	ini_close()
}