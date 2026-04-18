import 'package:get/get.dart';
import '../models/product_model.dart';
import '../services/api_service.dart';

class HomeController extends GetxController {
  var products = <ProductModel>[].obs;
  var isLoading = true.obs;

  var isSaleActive = false.obs;

  void toggleSale() {
    isSaleActive.value = true;
  }

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  void fetchProducts() async {
    try {
      isLoading(true);

      var data = await ApiService.fetchProducts();
      products.assignAll(data);
    } catch (e) {
      print(e);
    } finally {
      isLoading(false);
    }
  }

  // -------------------- Favourite Page --------------------
  var favouriteProducts = <dynamic>[].obs;

  void toggleFavourite(product) {
    if (favouriteProducts.contains(product)) {
      favouriteProducts.remove(product);
    } else {
      favouriteProducts.add(product);
    }
  }

  bool isFavourite(product) {
    return favouriteProducts.contains(product);
  }
  // -------------------- Favourite Page --------------------

  // ================= SEARCH FEATURE =================
  var searchText = ''.obs;

  // ================= SORT FEATURE =================
  var isPriceLowToHigh = false.obs;

  List get filteredFavourites {
    List list;

    if (searchText.value.isEmpty) {
      list = favouriteProducts.toList();
    } else {
      list = favouriteProducts.where((product) {
        return product.title.toLowerCase().contains(
          searchText.value.toLowerCase(),
        );
      }).toList();
    }

    if (isPriceLowToHigh.value) {
      list.sort((a, b) => a.price.compareTo(b.price));
    }

    return list;
  }

  void togglePriceSort() {
    isPriceLowToHigh.value = !isPriceLowToHigh.value;
  }
  // ================= SEARCH FEATURE =================

  // ================= Grid VIEW TOGGLE =================
  var isGridView = false.obs;

  void toggleView() {
    isGridView.value = !isGridView.value;
  }
  // ================= Grid VIEW TOGGLE =================

  // ================= BAG FEATURE =================
  var bagProducts = <dynamic>[].obs;

  void addToBag(product) {
    if (!bagProducts.contains(product)) {
      bagProducts.add(product);
    }
  }

  // ================= BAG FEATURE =================
}
