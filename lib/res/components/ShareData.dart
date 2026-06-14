import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ShareData {
  static Future<void> shareFileAndText(String text, String filePath) async {
    if (filePath.isNotEmpty) {
      List<String> images = [];
      images.clear();
      final url = Uri.parse(filePath);
      var path = '';
      print('url==>$url');
      final response = await http.get(url);
      final bytes = response.bodyBytes;
      final temp = await getTemporaryDirectory();
      DateTime now = DateTime.now();
      String formattedDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);
      print("asdfasdfadfasdf ==> $formattedDate");
      path = '${temp.path}/image$formattedDate.jpg';
      File(path).writeAsBytesSync(bytes);
      images.add(path);
      print('imagePath==> $path');
      await Share.shareXFiles([XFile(path)], text: text,);
    } else {
      Share.share(text);
    }
  }


  static Future<void> shareVideoAndText(String shareText, String videoUrl) async {
    try {
      // Get temp directory
      final tempDir = await getTemporaryDirectory();
      final fileName = videoUrl.split('/').last;
      final filePath = '${tempDir.path}/$fileName';

      // Download video from URL
      final response = await http.get(Uri.parse(videoUrl));
      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);

      // Share video and text
      await Share.shareXFiles(
        [XFile(filePath)],
        text: shareText,
      );
    } catch (e) {
      print("Share failed: $e");
    }
  }

}
