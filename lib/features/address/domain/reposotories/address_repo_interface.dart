import 'package:dhahar_lib_customer/common/enums/data_source_enum.dart';
import 'package:dhahar_lib_customer/features/address/domain/models/address_model.dart';
import 'package:dhahar_lib_customer/interface/repository_interface.dart';

abstract class AddressRepoInterface<T> implements RepositoryInterface<AddressModel> {
  @override
  Future<List<AddressModel>?> getList({int? offset, bool isLocal = false, DataSourceEnum? source});
}