package;

import sys.io.File;
import sys.FileSystem;
import haxe.Json;
import Section.SwagSection;

using StringTools;

class ChartParser
{
	static public function parse(songName:String, section:Int):Array<Dynamic>
	{
		var songPath:String = Paths.formatToSongPath(songName);
		var jsonPath:String = Paths.getPreloadPath('data/' + songPath + '.json');
		
		#if MODS_ALLOWED
		var modPath:String = Paths.modsJson(songPath);
		if (FileSystem.exists(modPath)) {
			jsonPath = modPath;
		}
		#end

		if (!FileSystem.exists(jsonPath)) {
			trace('Chart JSON not found: ' + jsonPath);
			return [];
		}

		try {
			var rawJson:String = File.getContent(jsonPath);
			var cleanJson:String = JsonUtil.sanitizeJson(rawJson);
			var songData:Dynamic = Json.parse(cleanJson);
			
			if (songData != null && songData.song != null && songData.song.notes != null) {
				var notes:Array<SwagSection> = songData.song.notes;
				if (section >= 0 && section < notes.length) {
					return notes[section].sectionNotes;
				}
			}
		} catch (e:Dynamic) {
			trace('Error parsing chart JSON for $songName section $section: ' + e);
		}
		
		return [];
	}
}