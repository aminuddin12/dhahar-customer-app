import 'package:dhahar_lib_customer/common/enums/data_source_enum.dart';
import 'package:dhahar_lib_customer/features/notification/domain/models/notification_model.dart';
import 'package:dhahar_lib_customer/interface/repository_interface.dart';

abstract class NotificationRepositoryInterface extends RepositoryInterface {
  @override
  Future<List<NotificationModel>?> getList({int? offset, DataSourceEnum? source});
  void saveSeenNotificationCount(int count);
  int? getSeenNotificationCount();
  List<int> getNotificationIdList();
  void addSeenNotificationIdList(List<int> notificationList);
}