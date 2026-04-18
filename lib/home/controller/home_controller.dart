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
    } catch(e) {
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
  var searchText = ''.obs; // ✅ NEW

   // ================= SORT FEATURE =================
  var isPriceLowToHigh = false.obs; // ✅ NEW

  List get filteredFavourites { // ✅ CHANGED
    List list;

    if (searchText.value.isEmpty) {
      list = favouriteProducts.toList();
    } else {
      list = favouriteProducts.where((product) {
        return product.title
            .toLowerCase()
            .contains(searchText.value.toLowerCase());
      }).toList();
    }

    // ✅ APPLY SORT
    if (isPriceLowToHigh.value) {
      list.sort((a, b) => a.price.compareTo(b.price));
    }

    return list;
  }

  void togglePriceSort() { // ✅ NEW
    isPriceLowToHigh.value = !isPriceLowToHigh.value;
  }
  // ================= SEARCH FEATURE =================


  // ================= Grid VIEW TOGGLE =================
  var isGridView = false.obs; // ✅ NEW

  void toggleView() { // ✅ NEW
    isGridView.value = !isGridView.value;
  }
  // ================= Grid VIEW TOGGLE =================


  // ================= BAG FEATURE =================
  var bagProducts = <dynamic>[].obs; // ✅ NEW

  void addToBag(product) { // ✅ NEW
    if (!bagProducts.contains(product)) {
      bagProducts.add(product);
    }
  }
  // ================= BAG FEATURE =================
}