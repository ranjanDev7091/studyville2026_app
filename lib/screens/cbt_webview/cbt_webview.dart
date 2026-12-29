import 'package:flutter/material.dart';
import 'package:fwfh_webview/fwfh_webview.dart';
import 'package:get/get.dart';
import '../../widget/rs_app_bar.dart';


class CbtWebView extends StatefulWidget {
  final String url;
  final String pdfUrl;
  final String title;

  const CbtWebView({super.key, this.url = "", this.title = "", this.pdfUrl = ""});

  @override
  _CbtWebViewState createState() =>
      _CbtWebViewState(url: url, title: title, pdfUrl: pdfUrl);
}

class _CbtWebViewState extends State<CbtWebView> {
  // final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  String url;
  String pdfUrl;
  String title;

  _CbtWebViewState({this.url = "", this.title = "", this.pdfUrl = ""});

  // late WebViewXController webviewController;
  final initialContent = 'https://www.google.com/';

  // final initialContent =
  //     '<h4> This is some hardcoded HTML code embedded inside the webview <h4> <h2> Hello world! <h2>';
  final executeJsErrorMessage =
      'Failed to execute this task because the current content is (probably) URL that allows iframe embedding, on Web.\n\n'
      'A short reason for this is that, when a normal URL is embedded in the iframe, you do not actually own that content so you cant call your custom functions\n'
      '(read the documentation to find out why).';

  String? employeeID;

  Size get screenSize => MediaQuery.of(context).size;
  String pathPDF = "";
  static const int _initialPage = 1;

  @override
  void initState() {
    super.initState();

    // if(pdfUrl.isNotEmpty){
    //   createFileOfPdfUrl().then((f) {
    //     setState(() {
    //       pathPDF = f.path;
    //       print(pathPDF);
    //     });
    //   });
    // }
  }

  @override
  void dispose() {
    // webviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return /*pdfUrl.isNotEmpty
        ? PDFViewerScaffold(
            appBar: CbtAppBar(title: title),
            path: pdfUrl)
        :*/
        Scaffold(
      appBar: title.isNotEmpty
          ? CbtAppBar(
              title: title, onBackData: () { Get.back();},
            )
          : null,
      body: /*pdfUrl.isNotEmpty
          ? Container(
            child: PDFViewerCachedFromUrl(
              url: "http://demo.codebright.in//media/file-data/Hindi%20Vyakaran%20TB%2010.pdf",
            ) )*//*SizedBox(
            child: SfPdfViewer.network(
                pdfUrl,
                canShowScrollHead: true,
                key: _pdfViewerKey,
              ),
          )*/
          /*:*/ SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: WebView(
                url,
                aspectRatio: 16 / 8,
              ),
            ),
    );
  }


  Widget buildSpace({
    Axis direction = Axis.horizontal,
    double amount = 0.2,
    bool flex = true,
  }) {
    return flex
        ? Flexible(
            child: FractionallySizedBox(
              widthFactor: direction == Axis.horizontal ? amount : null,
              heightFactor: direction == Axis.vertical ? amount : null,
            ),
          )
        : SizedBox(
            width: direction == Axis.horizontal ? amount : null,
            height: direction == Axis.vertical ? amount : null,
          );
  }
}

