import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:grocery_app/consts/contss.dart';
import 'package:grocery_app/models/products_model.dart';
import 'package:grocery_app/providers/products_provider.dart';
import 'package:grocery_app/providers/wishlist_provider.dart';
import 'package:provider/provider.dart';

import '../services/utils.dart';
import '../widgets/back_widget.dart';
import '../widgets/empty_products_widget.dart';
import '../widgets/feed_items.dart';
import '../widgets/product_grid_skeleton.dart';
import '../widgets/text_widget.dart';

class FeedsScreen extends StatefulWidget {
  static const routeName = "/FeedsScreenState";
  const FeedsScreen({Key? key}) : super(key: key);

  @override
  State<FeedsScreen> createState() => _FeedsScreenState();
}

class _FeedsScreenState extends State<FeedsScreen> {
  final TextEditingController? _searchTextController = TextEditingController();
  final FocusNode _searchTextFocusNode = FocusNode();
  bool _onSaleOnly = false;
  bool _favoritesOnly = false;
  _PriceSort _priceSort = _PriceSort.none;

  List<ProductModel> _applyFilters(
      List<ProductModel> baseList, Set<String> favoriteIds) {
    var filtered = baseList;
    if (_onSaleOnly) {
      filtered = filtered.where((product) => product.isOnSale).toList();
    }
    if (_favoritesOnly) {
      filtered =
          filtered.where((product) => favoriteIds.contains(product.id)).toList();
    }
    if (_priceSort != _PriceSort.none) {
      filtered = [...filtered];
      filtered.sort((a, b) {
        final aPrice = a.isOnSale ? a.salePrice : a.price;
        final bPrice = b.isOnSale ? b.salePrice : b.price;
        if (_priceSort == _PriceSort.lowToHigh) {
          return aPrice.compareTo(bPrice);
        }
        return bPrice.compareTo(aPrice);
      });
    }
    return filtered;
  }

  Future<void> _refreshProducts() async {
    final productsProvider = Provider.of<ProductsProvider>(context, listen: false);
    await productsProvider.seedProductsIfEmpty();
    await productsProvider.fetchProducts(force: true);
    await Provider.of<WishlistProvider>(context, listen: false).fetchWishlist();
  }

  @override
  void dispose() {
    _searchTextController!.dispose();
    _searchTextFocusNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final productsProvider =
          Provider.of<ProductsProvider>(context, listen: false);
      final wishlistProvider =
          Provider.of<WishlistProvider>(context, listen: false);
      await productsProvider.seedProductsIfEmpty();
      await productsProvider.fetchProducts();
      await wishlistProvider.fetchWishlist();
    });
    super.initState();
  }

  void _clearFilters() {
    setState(() {
      _onSaleOnly = false;
      _favoritesOnly = false;
      _priceSort = _PriceSort.none;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color color = Utils(context).color;
    Size size = Utils(context).getScreenSize;
    final productsProvider = Provider.of<ProductsProvider>(context);
    final wishlistProvider = Provider.of<WishlistProvider>(context);
    List<ProductModel> allProducts = productsProvider.getProducts;
    if (productsProvider.isLoading) {
      return Scaffold(
        body: ProductGridSkeleton(
          itemCount: 6,
          childAspectRatio: size.width / (size.height * 0.61),
        ),
      );
    }
    if (productsProvider.errorMessage != null) {
      return const Scaffold(
        body: EmptyProdWidget(text: 'Failed to load products'),
      );
    }
    if (allProducts.isEmpty) {
      return const Scaffold(
        body: EmptyProdWidget(text: 'No products yet'),
      );
    }
    return Scaffold(
      appBar: AppBar(
        leading: const BackWidget(),
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        centerTitle: true,
        title: TextWidget(
          text: 'All Products',
          color: color,
          textSize: 20.0,
          isTitle: true,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshProducts,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              height: kBottomNavigationBarHeight,
              child: TextField(
                focusNode: _searchTextFocusNode,
                controller: _searchTextController,
                onChanged: (valuee) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: Colors.greenAccent, width: 1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: Colors.greenAccent, width: 1),
                  ),
                  hintText: "What's in your mind",
                  prefixIcon: const Icon(Icons.search),
                  suffix: IconButton(
                    onPressed: () {
                      _searchTextController!.clear();
                      _searchTextFocusNode.unfocus();
                    },
                    icon: Icon(
                      Icons.close,
                      color: _searchTextFocusNode.hasFocus ? Colors.red : color,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FilterChip(
                  label: const Text('On sale'),
                  selected: _onSaleOnly,
                  onSelected: (value) {
                    setState(() {
                      _onSaleOnly = value;
                    });
                  },
                ),
                FilterChip(
                  label: const Text('Favorites'),
                  selected: _favoritesOnly,
                  onSelected: (value) {
                    setState(() {
                      _favoritesOnly = value;
                    });
                  },
                ),
                FilterChip(
                  label: const Text('Price ↑'),
                  selected: _priceSort == _PriceSort.lowToHigh,
                  onSelected: (value) {
                    setState(() {
                      _priceSort =
                          value ? _PriceSort.lowToHigh : _PriceSort.none;
                    });
                  },
                ),
                FilterChip(
                  label: const Text('Price ↓'),
                  selected: _priceSort == _PriceSort.highToLow,
                  onSelected: (value) {
                    setState(() {
                      _priceSort =
                          value ? _PriceSort.highToLow : _PriceSort.none;
                    });
                  },
                ),
                if (_onSaleOnly ||
                    _favoritesOnly ||
                    _priceSort != _PriceSort.none)
                  TextButton(
                    onPressed: _clearFilters,
                    child: const Text('Clear'),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Builder(builder: (context) {
            final searchText = _searchTextController!.text;
            final baseList = searchText.isNotEmpty
                ? productsProvider.searchQuery(searchText)
                : allProducts;
            final favoriteIds = wishlistProvider.getWishlistItems.keys.toSet();
            final filteredProducts = _applyFilters(baseList, favoriteIds);
            if (searchText.isNotEmpty && filteredProducts.isEmpty) {
              return const EmptyProdWidget(
                  text: 'No products found, please try another keyword');
            }
            if (filteredProducts.isEmpty) {
              return const EmptyProdWidget(text: 'No products match filters');
            }
            return GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              padding: EdgeInsets.zero,
              childAspectRatio: size.width / (size.height * 0.70),
              children: List.generate(filteredProducts.length, (index) {
                return ChangeNotifierProvider.value(
                  value: filteredProducts[index],
                  child: const FeedsWidget(),
                );
              }),
            );
          }),
          ]),
        ),
      ),
    );
  }
}

enum _PriceSort { none, lowToHigh, highToLow }
