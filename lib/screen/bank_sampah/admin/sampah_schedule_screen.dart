import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/response/sch_response.dart';
import 'package:lentera/screen/bank_sampah/admin/add_schedule_screen.dart';
import 'package:lentera/screen/bank_sampah/admin/edit_schedule_screen.dart';
import 'package:lentera/util.dart';

class SampahScheduleScreen extends StatefulWidget {
  const SampahScheduleScreen({super.key, required this.rwId, required this.bankId});

  final int rwId;
  final String bankId;

  @override
  State<SampahScheduleScreen> createState() => _SampahScheduleScreenState();
}

class _SampahScheduleScreenState extends State<SampahScheduleScreen> {
  late ApiService apiService;

  List<Sch> schs = [];
  bool isLoading = false;

  Future<void> sch() async {
    setState(() {
      isLoading = true;
    });
    final response = await apiService.sch(widget.rwId.toString());
    if (response is SchResponse) {
      if (!response.error) {
        setState(() {
          isLoading = false;
          schs = response.results;
        });
      }
    }
  }

  @override
  void initState() {
    apiService = ApiService();
    sch();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorFontUtil.red,
        onPressed: () async  {
          final result  = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddScheduleScreen(rwId: widget.rwId, bankId: widget.bankId,)));
          if (result != null) {
            sch();
          }
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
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
                  'Jadwal Penjemputan',
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: ColorFontUtil.poppins,
                  ),
                ),
              ],
            ),
            isLoading
                ? Expanded(
                  child: Center(
                    child: CircularProgressIndicator(color: ColorFontUtil.red),
                  ),
                )
                : Expanded(
                  child: ListView.builder(
                    itemCount: schs.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () async {
                          final result = await Navigator.push(context, MaterialPageRoute(builder: (context) => EditScheduleScreen(rwId: widget.rwId, sch: schs[index],)));
                          if (result != null) {
                            sch();
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.all(8),
                          margin: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: ColorFontUtil.green,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                Util.hari(schs[index].dayOfWeek),
                                style: TextStyle(
                                  fontFamily: ColorFontUtil.poppins,
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                schs[index].time,
                                style: TextStyle(
                                  fontFamily: ColorFontUtil.poppins,
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
