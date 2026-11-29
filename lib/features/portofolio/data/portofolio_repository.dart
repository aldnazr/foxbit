import 'package:foxbit/core/storage/hive_manager.dart';
import 'package:foxbit/shared/models/portofolio_model.dart';

class PortofolioRepository {
  static const String _dataKey = 'portofolioData';

  Future<List<PortofolioModel>> load() async {
    final stored = await HiveManager.readMapList(
      HiveManager.portofolioBox,
      _dataKey,
    );
    return stored.map(PortofolioModel.fromJson).toList();
  }

  Future<void> save(List<PortofolioModel> items) {
    final payload = items.map((item) => item.toJson()).toList();
    return HiveManager.writeMapList(
      HiveManager.portofolioBox,
      _dataKey,
      payload,
    );
  }
}
