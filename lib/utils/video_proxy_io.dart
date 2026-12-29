import 'dart:io';

class LocalVideoProxy {
  HttpServer? _server;
  HttpClient? _client;

  Future<Uri> start(Uri targetUri) async {
    await dispose();

    _client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 20)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;

    _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);

    // _server!.listen((HttpRequest request) async {
    //   try {
    //     final clientReq = await _client!.openUrl('GET', targetUri);
    //
    //     final rangeHeader = request.headers.value(HttpHeaders.rangeHeader);
    //     if (rangeHeader != null) {
    //       clientReq.headers.set(HttpHeaders.rangeHeader, rangeHeader);
    //     }
    //     clientReq.headers.set(
    //       HttpHeaders.userAgentHeader,
    //       'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36',
    //     );
    //
    //     final clientRes = await clientReq.close();
    //     request.response.statusCode = clientRes.statusCode;
    //
    //     final contentType =
    //     clientRes.headers.value(HttpHeaders.contentTypeHeader);
    //     request.response.headers.set(
    //       HttpHeaders.contentTypeHeader,
    //       contentType ?? 'video/mp4',
    //     );
    //
    //     final contentLength =
    //     clientRes.headers.value(HttpHeaders.contentLengthHeader);
    //     if (contentLength != null) {
    //       request.response.headers
    //           .set(HttpHeaders.contentLengthHeader, contentLength);
    //     }
    //
    //     final contentRange =
    //     clientRes.headers.value(HttpHeaders.contentRangeHeader);
    //     if (contentRange != null) {
    //       request.response.headers
    //           .set(HttpHeaders.contentRangeHeader, contentRange);
    //     }
    //
    //     request.response.headers.set(HttpHeaders.acceptRangesHeader, 'bytes');
    //     await clientRes.pipe(request.response);
    //   } catch (_) {
    //     try {
    //       await request.response.close();
    //     } catch (_) {}
    //   }
    // });

    _server!.listen((HttpRequest request) async {
      try {
        final method = request.method == 'HEAD' ? 'HEAD' : 'GET';
        final clientReq = await _client!.openUrl(method, targetUri);
        clientReq.followRedirects = true;

        final rangeHeader = request.headers.value(HttpHeaders.rangeHeader);
        if (rangeHeader != null) {
          clientReq.headers.set(HttpHeaders.rangeHeader, rangeHeader);
        }
        clientReq.headers.set(
          HttpHeaders.userAgentHeader,
          'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36',
        );

        final clientRes = await clientReq.close();
        request.response.bufferOutput = false;
        request.response.statusCode = clientRes.statusCode;

        final contentType =
        clientRes.headers.value(HttpHeaders.contentTypeHeader);
        request.response.headers.set(
          HttpHeaders.contentTypeHeader,
          (contentType == null || contentType.isEmpty)
              ? 'video/mp4'
              : contentType,
        );

        final contentLength =
        clientRes.headers.value(HttpHeaders.contentLengthHeader);
        if (contentLength != null) {
          request.response.headers
              .set(HttpHeaders.contentLengthHeader, contentLength);
        }

        final contentRange =
        clientRes.headers.value(HttpHeaders.contentRangeHeader);
        if (contentRange != null) {
          request.response.headers
              .set(HttpHeaders.contentRangeHeader, contentRange);
        }

        request.response.headers.set(HttpHeaders.acceptRangesHeader, 'bytes');

        if (method == 'HEAD') {
          await clientRes.drain();
          await request.response.close();
          return;
        }

        await clientRes.pipe(request.response);
      } catch (_) {
        try {
          await request.response.close();
        } catch (_) {}
      }
    });


    return Uri.parse('http://127.0.0.1:${_server!.port}/video.mp4');
  }

  Future<void> dispose() async {
    try {
      await _server?.close(force: true);
    } catch (_) {}
    _server = null;

    try {
      _client?.close(force: true);
    } catch (_) {}
    _client = null;
  }
}