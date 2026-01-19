import 'dart:html' as html;

class PresenzeService {
  static const String baseUrl = 'http://localhost:8080/api/presenze';

  /// 🔹 Download Excel (Flutter Web)
  /// Il token viene passato come Authorization header
  static void scaricaExcel(String token) {
    final url = '$baseUrl/export';

    final request = html.HttpRequest();
    request.open('GET', url);
    request.responseType = 'blob';
    request.setRequestHeader('Authorization', 'Bearer $token');

    request.onLoadEnd.listen((_) {
      if (request.status == 200) {
        final blob = request.response;
        final downloadUrl = html.Url.createObjectUrlFromBlob(blob);

        html.AnchorElement(href: downloadUrl)
          ..setAttribute('download', 'registro_presenze.xlsx')
          ..click();

        html.Url.revokeObjectUrl(downloadUrl);
      } else {
        print('Errore download Excel: ${request.status}');
      }
    });

    request.send();
  }
}
