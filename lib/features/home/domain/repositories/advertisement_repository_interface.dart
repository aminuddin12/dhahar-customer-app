import 'package:dhahar_lib_customer/common/enums/data_source_enum.dart';
import 'package:dhahar_lib_customer/features/home/domain/models/advertisement_model.dart';
import 'package:dhahar_lib_customer/interface/repository_interface.dart';

abstract class AdvertisementRepositoryInterface extends RepositoryInterface{
  @override
  Future<List<AdvertisementModel>?> getList({int? offset, DataSourceEnum? source});
}