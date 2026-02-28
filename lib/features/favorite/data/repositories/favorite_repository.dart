import 'package:multivendorsapp/features/shared/data/model/product_item_model.dart';
import 'package:multivendorsapp/core/error/result.dart';

abstract class FavoriteRepository {
  Future<Result<List<ProductItemModel>>> getFavorites();
  Future<Result<void>> removeFavorite(String productId);
  Future<Result<void>> toggleFavorite(String productId);
}
