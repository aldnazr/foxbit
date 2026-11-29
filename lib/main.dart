import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path_provider/path_provider.dart';
import 'package:foxbit/app/app.dart';
import 'package:foxbit/core/storage/hive_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID');

  final dir = await getApplicationDocumentsDirectory();
  await HiveManager.init(dir.path);

  runApp(const ProviderScope(child: FoxbitApp()));
}
