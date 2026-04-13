import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'core/theme.dart';
import 'services/gemini_service.dart';
import 'services/storage_service.dart';
import 'services/extractor_service.dart';
import 'views/dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load environment variables. In case of missing file, it will throw, so make sure it exists
  try {
    await dotenv.load(fileName: ".env");
  } catch(e) {
    debugPrint("No .env file found");
  }

  await Hive.initFlutter();
  
  final storageService = StorageService();
  await storageService.init();

  runApp(
    MultiProvider(
      providers: [
        Provider<GeminiService>(create: (_) => GeminiService()),
        Provider<ExtractorService>(create: (_) => ExtractorService()),
        Provider<StorageService>(create: (_) => storageService),
      ],
      child: const FocusLensApp(),
    ),
  );
}

class FocusLensApp extends StatelessWidget {
  const FocusLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Focus-Lens',
      theme: AppTheme.darkTheme,
      home: const Dashboard(),
      debugShowCheckedModeBanner: false,
    );
  }
}
