import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/provider/jelantah_provider.dart';
import 'package:lentera/screen/seperate/filter_dialog.dart';
import 'package:lentera/screen/seperate/item_sampah.dart';
import 'package:provider/provider.dart';

class JelantahScreen extends StatefulWidget {
  const JelantahScreen({super.key});

  @override
  State<JelantahScreen> createState() => _RwScreenState();
}

class _RwScreenState extends State<JelantahScreen> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((e) {
      Provider.of<JelantahProvider>(context, listen: false).dataReportM(1, 2 ,0);
    });
    super.initState();
  }

  Future<void> showDate(bool to) async {
    final DateTime? picked = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme:  ColorScheme.light(
              primary: ColorFontUtil.red, // header background color
              onPrimary: Colors.black, // header text color
              onSurface: Colors.black, // body text color
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.black, // button text color
              ),
            ),
          ),
          child: child!,
        );
      },
      context: context,
      locale: const Locale("id"),
      currentDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 100)),

    );
    if (picked != null) {
      final format = DateFormat('dd-MM-yyyy').format(picked);
      if (to) {
        Provider.of<JelantahProvider>(context,listen: false).setEnd(format);
      } else {
        Provider.of<JelantahProvider>(context,listen: false).setStart(format);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<JelantahProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      'Data Jelantah',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: ColorFontUtil.poppins,
                      ),
                    ),
                  ],
                ),
                IconButton(onPressed: () {
                  showModalBottomSheet(context: context, builder: (context) {
                    final provider1 = Provider.of<JelantahProvider>(context);
                    return FilterDialog(
                      applyTap: () {
                        Navigator.pop(context);
                      },
                      start: provider1.start,
                      end: provider1.end,
                      startTap: () {
                        showDate(false);
                      },
                      endTap: () {
                        showDate(true);
                      },
                      sort: provider1.sort,
                      sortChange: (String e) {
                        Provider.of<JelantahProvider>(context, listen: false).setSort(e);
                      },
                      clear: () {
                        Provider.of<JelantahProvider>(context, listen: false).clear();
                      },
                    );

                  });
                }, icon: Icon(Icons.filter_alt))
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
                  return ListView.builder(itemCount: items.length,
                      shrinkWrap: shrinkWrap,
                      itemBuilder: (context, index) {
                        return ItemSampah(data: items[index]);
                      });
                },
                itemsPerPage: 20,
                onLoadMore: (e) {
                  if(e > 1) {
                    Provider.of<JelantahProvider>(context, listen: false)
                        .loadMoreDataReport(
                        e,2,0);
                  }
                },
                hasReachedMax: provider.isMaxReached,
                delegate: EnhancedDelegate(
                  listOfData: provider.dataReports,
                  status: provider.enhancedStatus,
                  emptyWidgetConfig: EmptyWidgetConfig(title: "Belum ada data",
                  ),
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
