import 'package:dhahar_lib_customer/common/enums/data_source_enum.dart';
import 'package:dhahar_lib_customer/features/home/domain/models/advertisement_model.dart';

abstract class AdvertisementServiceInterface {
  Future<List<AdvertisementModel>?> getAdvertisementList({required DataSourceEnum source});
}