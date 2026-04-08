import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:grocery_app/widgets/on_sale_widget.dart';
import 'package:grocery_app/widgets/text_widget.dart';
import 'package:provider/provider.dart';

import '../models/products_model.dart';
import '../providers/products_provider.dart';
import '../services/utils.dart';
import '../widgets/back_widget.dart';
import '../widgets/empty_products_widget.dart';
import '../widgets/product_grid_skeleton.dart';

class OnSaleScreen extends StatelessWidget {
  static const routeName = "/OnSaleScreen";
  const OnSaleScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final productProviders = Provider.of<ProductsProvider>(context);
    List<ProductModel> productsOnSale = productProviders.getOnSaleProducts;
    final Color color = Utils(context).color;
    Size size = Utils(context).getScreenSize;
    if (productProviders.isLoading) {
      return Scaffold(
        body: ProductGridSkeleton(
          itemCount: 6,
          childAspectRatio: size.width / (size.height * 0.45),
        ),
      );
    }
    if (productProviders.errorMessage != null) {
      return const Scaffold(
        body: EmptyProdWidget(text: 'Failed to load products'),
      );
    }
    Future<void> refreshProducts() async {
      await productProviders.seedProductsIfEmpty();
      await productProviders.fetchProducts();
    }
    return Scaffold(
      appBar: AppBar(
        leading: const BackWidget(),
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: TextWidget(
          text: 'Products on sale',
          color: color,
          textSize: 24.0,
          isTitle: true,
        ),
      ),
      body: productsOnSale.isEmpty
          ? const EmptyProdWidget(
              text: 'No products on sale yet!,\nStay tuned',
            )
          : RefreshIndicator(
              onRefresh: refreshProducts,
              child: GridView.count(
                physics: const AlwaysScrollableScrollPhysics(),
                crossAxisCount: 2,
                padding: EdgeInsets.zero,
                // crossAxisSpacing: 10,
                childAspectRatio: size.width / (size.height * 0.45),
                children: List.generate(productsOnSale.length, (index) {
                  return ChangeNotifierProvider.value(
                    value: productsOnSale[index],
                    child: const OnSaleWidget(),
                  );
                }),
              ),
            ),
    );
  }
}
