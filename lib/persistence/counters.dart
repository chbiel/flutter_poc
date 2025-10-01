import 'package:drift/drift.dart';
import 'package:play_around/persistence/database.dart';

part 'counters.g.dart';

@DriftAccessor(tables: [Counters])
class CountersDao extends DatabaseAccessor<AppDatabase> with _$CountersDaoMixin {
  CountersDao(super.db);

  Future<List<Counter>> getAllCounters() => select(counters).get();

  Future<Counter> initializeCounter() => into(counters).insertReturning(CountersCompanion(value: Value(0)));

  Future<int> insertCounter(CountersCompanion counter) => into(counters).insert(counter);

  Future<int> deleteCounter(String id) => (delete(counters)..where((tbl) => tbl.id.equals(id))).go();

  Future<int> updateCounter(String id, int value) => update(counters).write(Counter(id: id, value: value));

  // (update(counters)..where((tbl) => tbl.id.equals(id))).write(
  // CountersCompanion(value: Value(value)),

  Future<void> incrementCounter(String id) {
    return customStatement("UPDATE counters SET value = value + 1 WHERE id = ?", [id]);
  }
}
