import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'data/models/weekend_task.dart';
import 'data/models/stock_item.dart';
import 'data/models/weekend_summary.dart';
import 'data/models/mood.dart';
import 'data/models/app_settings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ステータスバーの設定
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  // 画面の向きを縦に固定
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Hiveの初期化
  await Hive.initFlutter();

  // Hive アダプターの登録
  Hive.registerAdapter(WeekendTaskAdapter());
  Hive.registerAdapter(StockItemAdapter());
  Hive.registerAdapter(WeekendSummaryAdapter());
  Hive.registerAdapter(MoodAdapter());
  Hive.registerAdapter(AppSettingsAdapter());

  runApp(
    const ProviderScope(
      child: WeekenderApp(),
    ),
  );
}
