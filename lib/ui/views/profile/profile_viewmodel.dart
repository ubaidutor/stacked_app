import 'package:stacked/stacked.dart';

class ProfileViewModel extends BaseViewModel {
  String _name = '';
  String get name => _name;

  void updateName(String value) {
    _name = value;
    rebuildUi();
  }
}
