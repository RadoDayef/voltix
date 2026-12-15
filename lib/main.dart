import 'package:flutter/cupertino.dart';
import 'package:voltix/app/my_app.dart';
import 'package:voltix/core/injection/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Injection.setUp();
  runApp(MyApp());
}
