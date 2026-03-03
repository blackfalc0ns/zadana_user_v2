import 'package:latlong2/latlong.dart' as ll;
import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../datasources/location_datasource.dart';
import '../models/location_model.dart';
import '../models/location_search_result.dart';

/// Location repository
class LocationRepository {
  final LocationDataSource _dataSource;

  LocationRepository({required LocationDataSource dataSource})
      : _dataSource = dataSource;

  /// Get address from coordinates
  Future<Result<String>> getAddressFromCoordinates(
    double latitude,
    double longitude,
  ) async {
    try {
      final address = await _dataSource.getAddressFromCoordinates(latitude, longitude);
      return Result.success(address);
    } on LocationRepositoryException catch (e) {
      return Result.failure(ServerFailure(message: e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(message: 'Unexpected error: $e'));
    }
  }
  
  /// Get address from LatLng
  Future<Result<String>> getAddressFromLatLng(
    ll.LatLng coordinates,
  ) async {
    try {
      final address = await _dataSource.getAddressFromLatLng(coordinates);
      return Result.success(address);
    } on LocationRepositoryException catch (e) {
      return Result.failure(ServerFailure(message: e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(message: 'Unexpected error: $e'));
    }
  }
  
  /// Create location model from coordinates
  Future<Result<LocationModel>> createLocationModel({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final addressResult = await getAddressFromCoordinates(latitude, longitude);
      
      return addressResult.when(
        failure: (failure) => Result.failure(failure),
        success: (address) => Result.success(LocationModel.fromCoordinates(
          latitude: latitude,
          longitude: longitude,
          address: address,
        )),
      );
    } catch (e) {
      return Result.failure(UnexpectedFailure(message: 'Unexpected error: $e'));
    }
  }
  
  /// Search locations by query
  Future<Result<List<LocationSearchResult>>> searchLocations(String query) async {
    try {
      final results = await _dataSource.searchLocations(query);
      return Result.success(results);
    } on LocationRepositoryException catch (e) {
      return Result.failure(ServerFailure(message: e.message));
    } catch (e) {
      return Result.failure(UnexpectedFailure(message: 'Unexpected error: $e'));
    }
  }
}

/// Location repository exception
class LocationRepositoryException implements Exception {
  final String message;
  
  const LocationRepositoryException(this.message);
  
  @override
  String toString() => 'LocationRepositoryException: $message';
}
