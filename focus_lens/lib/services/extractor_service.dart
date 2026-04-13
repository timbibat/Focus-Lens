import 'dart:io';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class ExtractorService {
  Future<String> extractFromYoutube(String url) async {
    var yt = YoutubeExplode();
    try {
      var video = await yt.videos.get(url);
      var manifest = await yt.videos.closedCaptions.getManifest(video.id);
      if (manifest.tracks.isNotEmpty) {
        var trackInfo = manifest.tracks.first;
        var track = await yt.videos.closedCaptions.get(trackInfo);
        return track.captions.map((e) => e.text).join(' ');
      }
      return "No captions found.";
    } catch (e) {
      return "Error extracting youtube captions: $e";
    } finally {
      yt.close();
    }
  }

  Future<String> extractFromPdf(String filePath) async {
    try {
      final bytes = await File(filePath).readAsBytes();
      final PdfDocument document = PdfDocument(inputBytes: bytes);
      String text = PdfTextExtractor(document).extractText();
      document.dispose();
      return text;
    } catch (e) {
      return "Error extracting PDF: $e";
    }
  }
}
