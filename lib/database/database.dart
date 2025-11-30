import 'database_service.dart';
import 'database_io_impl.dart' if (dart.library.html) 'database_web_impl.dart';

DatabaseService getDatabaseService() {
  return DatabaseIoImpl.instance;
}
