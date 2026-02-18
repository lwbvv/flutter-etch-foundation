import 'package:url_launcher/url_launcher.dart';

void openInAppWebView(String url) async {
  final uri = Uri.parse(url);

  if (await canLaunchUrl(uri)) {
    await launchUrl(
      uri,
      mode: LaunchMode.inAppWebView, // 인앱 웹뷰로 열기!
    );
  } else {
    throw 'Could not launch $url';
  }
}