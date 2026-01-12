import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/weekend_task.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/date_utils.dart' as app_date;

/// タスクリポジトリ
class TaskRepository {
  static const _uuid = Uuid();
  
  Box<WeekendTask>? _box;

  /// Boxを取得
  Future<Box<WeekendTask>> get box async {
    _box ??= await Hive.openBox<WeekendTask>(AppConstants.tasksBoxName);
    return _box!;
  }

  /// 今週末のタスク一覧を取得
  Future<List<WeekendTask>> getThisWeekendTasks() async {
    final taskBox = await box;
    final saturday = app_date.DateUtils.getThisWeekendSaturday();
    
    return taskBox.values
        .where((task) => app_date.DateUtils.isSameDay(task.weekendDate, saturday))
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  /// 特定の週末のタスク一覧を取得
  Future<List<WeekendTask>> getTasksByWeekend(DateTime weekendDate) async {
    final taskBox = await box;
    
    return taskBox.values
        .where((task) => app_date.DateUtils.isSameDay(task.weekendDate, weekendDate))
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  /// タスクを追加
  Future<WeekendTask> addTask({
    required String title,
    String? memo,
    DateTime? weekendDate,
  }) async {
    final taskBox = await box;
    final saturday = weekendDate ?? app_date.DateUtils.getThisWeekendSaturday();
    
    final task = WeekendTask(
      id: _uuid.v4(),
      title: title,
      memo: memo,
      isCompleted: false,
      createdAt: DateTime.now(),
      weekendDate: saturday,
    );
    
    await taskBox.put(task.id, task);
    return task;
  }

  /// タスクを更新
  Future<void> updateTask(WeekendTask task) async {
    final taskBox = await box;
    await taskBox.put(task.id, task);
  }

  /// タスクの完了状態をトグル
  Future<WeekendTask> toggleTaskCompletion(String taskId) async {
    final taskBox = await box;
    final task = taskBox.get(taskId);
    
    if (task == null) {
      throw Exception('Task not found: $taskId');
    }
    
    task.toggleCompleted();
    await taskBox.put(taskId, task);
    return task;
  }

  /// タスクを削除
  Future<void> deleteTask(String taskId) async {
    final taskBox = await box;
    await taskBox.delete(taskId);
  }

  /// 今週末の完了タスク数を取得
  Future<int> getCompletedCount() async {
    final tasks = await getThisWeekendTasks();
    return tasks.where((t) => t.isCompleted).length;
  }

  /// 今週末の総タスク数を取得
  Future<int> getTotalCount() async {
    final tasks = await getThisWeekendTasks();
    return tasks.length;
  }

  /// タスクを来週に持ち越し
  Future<WeekendTask> carryOverTask(WeekendTask task) async {
    final taskBox = await box;
    final nextSaturday = app_date.DateUtils.getNextWeekendSaturday();
    
    final newTask = WeekendTask(
      id: _uuid.v4(),
      title: task.title,
      memo: task.memo,
      isCompleted: false,
      createdAt: DateTime.now(),
      weekendDate: nextSaturday,
    );
    
    await taskBox.put(newTask.id, newTask);
    return newTask;
  }

  /// 複数のタスクを来週に持ち越し
  Future<List<WeekendTask>> carryOverTasks(List<WeekendTask> tasks) async {
    final newTasks = <WeekendTask>[];
    for (final task in tasks) {
      final newTask = await carryOverTask(task);
      newTasks.add(newTask);
    }
    return newTasks;
  }

  /// IDでタスクを取得
  Future<WeekendTask?> getTaskById(String taskId) async {
    final taskBox = await box;
    return taskBox.get(taskId);
  }

  /// すべてのタスクを削除
  Future<void> deleteAllTasks() async {
    final taskBox = await box;
    await taskBox.clear();
  }

  /// Boxを閉じる
  Future<void> close() async {
    await _box?.close();
    _box = null;
  }
}
