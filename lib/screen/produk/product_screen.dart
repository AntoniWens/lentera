import 'package:cached_network_image/cached_network_image.dart';
import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/preferences.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/configuration.dart';
import 'package:lentera/provider/home_provider.dart';
import 'package:lentera/provider/product_provider.dart';
import 'package:lentera/screen/produk/admin/add_product_screen.dart';
import 'package:lentera/screen/produk/admin/edit_product_screen.dart';
import 'package:lentera/screen/seperate/dialog_confirm.dart';
import 'package:lentera/util.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  late ApiService apiService;

  @override
  void initState() {
    apiService = ApiService();
    WidgetsBinding.instance.addPostFrameCallback((e) {
      Provider.of<ProductProvider>(context, listen: false).productsM(1);
    });
    super.initState();
  }

  Future<void> _deleteProduct(
      BuildContext context,
      int id
      ) async {
    ColorFontUtil.showLoading(context);

    final response = await apiService.deleteProduct(id);

    if (!context.mounted) return;
    Navigator.pop(context);

    if (response.runtimeType == DefaultResponse) {
      final responseData = response as DefaultResponse;
      if (responseData.error) {
        if (context.mounted) {
          _showSnackBar(responseData.message);
        }
      } else {
        if (!context.mounted) return;
        Provider.of<ProductProvider>(context, listen: false).productsM(1);
      }
    } else {
      if (!context.mounted) return;
      _showSnackBar(response.toString());
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }
  Future<void> openWhatsApp(String phone, String message) async {
    final whatsappUrl = Uri.parse("https://wa.me/$phone?text=${Uri.encodeComponent(message)}");

    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
    } else {
      throw 'WhatsApp tidak terpasang atau tidak bisa dibuka';
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: Provider.of<HomeProvider>(context, listen: false).role == '1' ? null : FloatingActionButton(onPressed: () async{
        final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddProductScreen()));
        if(result != null) {
          Provider.of<ProductProvider>(context, listen: false).productsM(1);
        }
      }, backgroundColor: ColorFontUtil.red,child: Icon(Icons.add, color: Colors.white),),
      body: SafeArea( 
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Image.asset(
                    'assets/images/back-button.png',
                    width: 24,
                    height: 24,
                  ),
                ),
                Text(
                  'Produk',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),
              ],
            ),
            provider.isLoading
                ?  Expanded(
                child: Center(
                    child: CircularProgressIndicator(
                      color: ColorFontUtil.blue,
                    )))
                : Expanded(
              child: EnhancedPaginatedView(
                builder: (items, physics, reverse, shrinkWrap) {
                  return MasonryGridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    shrinkWrap: shrinkWrap,
                    padding: const EdgeInsets.all(12),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final product = items[index];
                      return GestureDetector(
                        onTap: () async{
                          if(Provider.of<HomeProvider>(context, listen: false).role == '0') {
                            final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => EditProductScreen(product: provider.products[index])));
                            if(result != null) {
                              Provider.of<ProductProvider>(context, listen: false).productsM(1);
                            }
                          } else {
                            openWhatsApp('+6281363733979',
                                provider.products[index].name);
                          }
                        },
                        child: Card(
                          elevation: 2,
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Stack(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                    child: CachedNetworkImage(imageUrl: '${Configuration.productUrl}${product.image}',
                                      placeholder: (_, __) => Image.asset('assets/images/placeholder.jpg', fit: BoxFit.fill,),
                                      errorWidget: (_, __, ___) => Image.asset('assets/images/placeholder.jpg', fit: BoxFit.fill,),
                                      fit: BoxFit.fill,
                                      height: 120,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          product.name,
                                          style:  TextStyle(fontWeight: FontWeight.bold, fontSize: 12, fontFamily: ColorFontUtil.poppins),
                                        ),
                                        const SizedBox(height: 4),
                                        Text('${Util.toRupiah(product.price)}', style:  TextStyle(color: Colors.green, fontFamily: ColorFontUtil.poppins)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Preferences.getUser()?.role == '0' ?
                              Positioned(
                                top: 0,
                                right: 0,
                                child: IconButton(
                                  icon: Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    showDialog(context: context, builder: (contextM) {
                                      return DialogConfirm(submit: () {
                                        Navigator.pop(context);
                                        _deleteProduct(context, provider.products[index].id);
                                      });
                                    });
                                  },
                                ),
                              ) : Container(),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                itemsPerPage: 20,
                onLoadMore: (e) {
                  if(e > 1) {
                    Provider.of<ProductProvider>(context, listen: false)
                        .loadMoreProducts(
                        e);
                  }
                },
                hasReachedMax: provider.isMaxReached,
                delegate: EnhancedDelegate(
                  listOfData: provider.products,
                  status: provider.enhancedStatus,
                  header: Container(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
