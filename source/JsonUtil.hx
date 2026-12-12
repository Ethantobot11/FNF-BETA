package;

class JsonUtil {
    public static function sanitizeJson(json:String):String {
        if (json == null || json.length == 0) return "{}";
        var buf = new StringBuf();
        for (i in 0...json.length) {
            var code = json.charCodeAt(i);
            if (code >= 32 || code == 9 || code == 10 || code == 13) {
                buf.addChar(code);
            }
        }
        return buf.toString();
    }

    public static function parseSafe(json:String):Dynamic {
        var clean = sanitizeJson(json);
        return haxe.Json.parse(clean);
    }
}