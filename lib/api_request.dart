class ApiRequests {
  ApiRequests._();

  static const String baseUrl = 'https://content.guardianapis.com/';

  static const String apiKey = 'c8689876-b2b5-4d44-a82f-718fc6efb1e7';
  static const String sections = '${baseUrl}sections?api-key=$apiKey';
  static String contentUrl(String contentId) =>
      '${baseUrl}${contentId}?api-key=${apiKey}';
 
}
