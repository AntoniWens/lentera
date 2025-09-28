import 'package:enhanced_paginated_view/enhanced_paginated_view.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/provider/rw_provider.dart';
import 'package:lentera/screen/bank_sampah/admin/sampah_schedule_screen.dart';
import 'package:lentera/screen/seperate/filter_dialog.dart';
import 'package:lentera/screen/seperate/item_sampah.dart';
import 'package:provider/provider.dart';

class RwScreen extends StatefulWidget {
  const RwScreen({
    super.key,
    required this.title,
    required this.id,
    required this.bankId,
  });

  final String title;
  final String bankId;
  final int id;

  @override
  State<RwScreen> createState() => _RwScreenState();
}

class _RwScreenState extends State<RwScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((e) {
      Provider.of<RwProvider>(
        context,
        listen: false,
      ).dataReportM(1, 1, widget.id);
    });

    super.initState();
  }

  Future<void> showDate(bool to) async {
    final DateTime? picked = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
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
        Provider.of<RwProvider>(context, listen: false).setEnd(format);
      } else {
        Provider.of<RwProvider>(context, listen: false).setStart(format);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RwProvider>(context);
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
                      'Data ${widget.title}',
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: ColorFontUtil.poppins,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        final provider1 = Provider.of<RwProvider>(context);
                        return FilterDialog(
                          applyTap: () {
                            Navigator.pop(context);
                            Provider.of<RwProvider>(
                              context,
                              listen: false,
                            ).dataReportM(1, 1, widget.id);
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
                            Provider.of<RwProvider>(
                              context,
                              listen: false,
                            ).setSort(e);
                          },
                          clear: () {
                            Provider.of<RwProvider>(
                              context,
                              listen: false,
                            ).clear();
                          },
                        );
                      },
                    );
                  },
                  icon: Icon(Icons.filter_alt),
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => SampahScheduleScreen(
                          rwId: widget.id,
                          bankId: widget.bankId,
                        ),
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.all(8),
                margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black26),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Ubah Jadwal Penjemputan',
                      style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        color: Colors.black,
                      ),
                    ),
                    Icon(Icons.arrow_right_alt),
                  ],
                ),
              ),
            ),
            provider.isLoading
                ? Expanded(
                  child: Center(
                    child: CircularProgressIndicator(color: ColorFontUtil.blue),
                  ),
                )
                : Expanded(
                  child: EnhancedPaginatedView(
                    builder: (items, physics, reverse, shrinkWrap) {
                      return ListView.builder(
                        itemCount: items.length,
                        shrinkWrap: shrinkWrap,
                        itemBuilder: (context, index) {
                          return ItemSampah(data: items[index]);
                        },
                      );
                    },
                    itemsPerPage: 20,
                    onLoadMore: (e) {
                      if (e > 1) {
                        Provider.of<RwProvider>(
                          context,
                          listen: false,
                        ).loadMoreDataReport(e, 1, widget.id);
                      }
                    },
                    hasReachedMax: provider.isMaxReached,
                    delegate: EnhancedDelegate(
                      listOfData: provider.dataReports,
                      status: provider.enhancedStatus,
                      emptyWidgetConfig: EmptyWidgetConfig(
                        title: "Belum ada data",
                      ),
                      header: Container(),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
