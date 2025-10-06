import 'package:get_it/get_it.dart';
import 'package:play_around/persistence/database.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<AppDatabase>(AppDatabase());
}
