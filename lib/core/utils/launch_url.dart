import 'package:url_launcher/url_launcher.dart' as launcher;

Future<void> launchUrl(String url) async {
  final uri = Uri.parse(url);
  await launcher.launchUrl(uri, mode: launcher.LaunchMode.externalApplication);
}
