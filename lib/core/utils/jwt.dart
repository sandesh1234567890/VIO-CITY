import 'dart:convert';

class JWTUtils {
  static String? getUserId(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));
      final map = jsonDecode(decoded) as Map<String, dynamic>;
      return map['_id']?.toString();
    } catch (_) {
      return null;
    }
  }
  static String? getUserType(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return null;
      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));
      final map = jsonDecode(decoded) as Map<String, dynamic>;
      return map['userType']?.toString();
    } catch (_) {
      return null;
    }
  }
  static bool isExpired(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return true;
      final payload = parts[1];
      final normalized = base64Url.normalize(payload);
      final decoded = utf8.decode(base64Url.decode(normalized));
      final map = jsonDecode(decoded) as Map<String, dynamic>;
      final exp = map['exp'] as num?;
      if (exp == null) return true;
      return DateTime.fromMillisecondsSinceEpoch((exp as num).toInt() * 1000).isBefore(DateTime.now());
    } catch (_) {
      return true;
    }
  }
}
