import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:foxbit/features/settings/data/settings_repository.dart';

part 'balance_visibility_controller.g.dart';

@Riverpod(keepAlive: true)
class BalanceVisibilityController extends _$BalanceVisibilityController {
  final _repository = SettingsRepository();

  bool _userChanged = false;

  @override
  bool build() {
    final stored = _repository.readHideBalance();
    if (stored != null) {
      return stored;
    }
    _load();
    return false;
  }

  Future<void> _load() async {
    final stored = await _repository.loadHideBalance();
    if (_userChanged) return;
    state = stored;
  }

  Future<void> toggle() async {
    _userChanged = true;
    final next = !state;
    state = next;
    await _repository.saveHideBalance(next);
  }
}
