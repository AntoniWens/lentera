import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/preferences.dart';
import 'package:lentera/api/response/login_response.dart';
import 'package:lentera/provider/history_provider.dart';
import 'package:lentera/provider/home_provider.dart';
import 'package:lentera/screen/detail_transaksi_screen.dart';
import 'package:lentera/screen/seperate/item_history.dart';
import 'package:lentera/screen/seperate/item_lapor.dart';
import 'package:lentera/screen/seperate/item_not_logged.dart';
import 'package:provider/provider.dart';

class HistoryNavScreen extends StatefulWidget {
  const HistoryNavScreen({super.key});

  @override
  State<HistoryNavScreen> createState() => _HistoryNavScreenState();
}

class _HistoryNavScreenState extends State<HistoryNavScreen> {

  late ApiService apiService;

  @override
  void initState() {
    apiService = ApiService();
    WidgetsBinding.instance.addPostFrameCallback((e) {
      Provider.of<HistoryProvider>(context, listen: false).ordersM(1);
      checkUser(context);
    });
    super.initState();
  }

  Future<void> checkUser(BuildContext context) async {
    final response = await apiService.checkUser(context);
    if (response.runtimeType == LoginResponse) {
      final resp = response as LoginResponse;
      if (!resp.error) {
        await Preferences.saveUser(resp.result!.user);
        if (context.mounted) {
          Provider.of<HomeProvider>(context, listen: false).setRole();
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HistoryProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Preferences.token().isEmpty ? Center(child: ItemNotLogged(),): Column(
        children: [
          SizedBox(height: 16,),
          Text('Riwayat Transaksi', style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            fontFamily: ColorFontUtil.poppins
          ),),
          provider.isLoading
              ?  Expanded(
              child: Center(
                  child: CircularProgressIndicator(
                    color: ColorFontUtil.blue,
                  )))
              : Expanded(
                child: EnhancedPaginatedView(
                  builder: (items, physics, reverse, shrinkWrap) {
                    return ListView.builder(
                      physics: physics,
                      shrinkWrap: shrinkWrap,
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                
                        return items[index].typeBank == 5 ? ItemLapor(data: provider.orders[index], onTap: () async {
                          if (Provider.of<HomeProvider>(context, listen: false).role == '0') {
                            final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => DetailTransaksiScreen(data: items[index],)));
                            if (result != null) {
                              Provider.of<HistoryProvider>(context, listen: false).ordersM(1);
                            }
                
                          }
                        },) : ItemHistory(data: items[index], onTap: () async {
                          if (Provider.of<HomeProvider>(context, listen: false).role == '0') {
                            final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => DetailTransaksiScreen(data: items[index],)));
                            if (result != null) {
                              Provider.of<HistoryProvider>(context, listen: false).ordersM(1);
                            }
                          }
                        },);
                      },
                    );
                  },
                  itemsPerPage: 20,
                  onLoadMore: (e) {
                    if(e > 1) {
                      Provider.of<HistoryProvider>(context, listen: false)
                          .loadMoreOrders(
                          e);
                    }
                  },
                  hasReachedMax: provider.isMaxReached,
                  delegate: EnhancedDelegate(
                    listOfData: provider.orders,
                    status: provider.enhancedStatus,
                    header: Container(),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
