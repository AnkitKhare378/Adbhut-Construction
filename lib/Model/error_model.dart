class ErrorModel {
  final String error;
  final String screen;
  final String timestamp;
  final String platform;
  final String userAgent;

  ErrorModel({
    required this.error,
    required this.screen,
    required this.timestamp,
    required this.platform,
    required this.userAgent,
  });

  Map<String, dynamic> toJson() {
    return {
      'error': error,
      'screen': screen,
      'timestamp': timestamp,
      'platform': platform,
      'userAgent': userAgent,
    };
  }
}
