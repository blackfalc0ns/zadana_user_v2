import 'package:multivendorsapp/core/error/failure.dart';
import 'package:multivendorsapp/core/error/result.dart';
// import 'package:multivendorsapp/core/error/api_exception.dart'; // fallback

import 'package:multivendorsapp/features/favorite/data/repositories/favorite_repository.dart';
import 'package:multivendorsapp/features/favorite/data/datasources/favorite_remote_data_source.dart';
import 'package:multivendorsapp/features/shared/data/model/product_item_model.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteRemoteDataSource _dataSource;

  FavoriteRepositoryImpl({required FavoriteRemoteDataSource dataSource})
    : _dataSource = dataSource;

  @override
  Future<Result<List<ProductItemModel>>> getFavorites() async {
    try {
      final productModels = await _dataSource.fetchFavorites();
      return Result.success(productModels);
    } catch (e) {
      return Result.failure(ServerFailure(message: 'Unknown error: $e'));
    }
  }

  @override
  Future<Result<void>> removeFavorite(String productId) async {
    try {
      await _dataSource.removeFavorite(productId);
      return const Result.success(null);
    } catch (e) {
      return Result.failure(
        ServerFailure(message: 'Failed to remove favorite: $e'),
      );
    }
  }

  @override
  Future<Result<void>> toggleFavorite(String productId) async {
    try {
      await _dataSource.toggleFavorite(productId);
      return const Result.success(null);
    } catch (e) {
      return Result.failure(
        ServerFailure(message: 'Failed to toggle favorite: $e'),
      );
    }
  }
}
