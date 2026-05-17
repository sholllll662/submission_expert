import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

class SecureHttpClient {
  static const _certificatePath = 'assets/certificates/tmdb.pem';

  static Future<http.Client> create() async {
    final sslCert = await rootBundle
        .load(_certificatePath)
        .timeout(const Duration(seconds: 5));
    final securityContext = SecurityContext(withTrustedRoots: false)
      ..setTrustedCertificatesBytes(_certificateBytes(sslCert));

    final httpClient = HttpClient(context: securityContext);
    return IOClient(httpClient);
  }

  static Uint8List _certificateBytes(ByteData data) {
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  }
}
