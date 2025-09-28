import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/api_service.dart';
import 'package:lentera/api/model/day_of_week.dart';
import 'package:lentera/api/response/default_response.dart';
import 'package:lentera/api/response/sch_response.dart';
import 'package:lentera/screen/seperate/custom_button.dart';

class EditScheduleScreen extends StatefulWidget {
  const EditScheduleScreen({super.key, required this.rwId, required this.sch});

  final int rwId;
  final Sch sch;

  @override
  State<EditScheduleScreen> createState() => _EditScheduleScreenState();
}

class _EditScheduleScreenState extends State<EditScheduleScreen> {

  final TextEditingController _time = TextEditingController();

  List<DayOfWeek> days = [
    DayOfWeek('Senin',7),
    DayOfWeek('Selasa',2),
    DayOfWeek('Rabu',3),
    DayOfWeek('Kamis',4),
    DayOfWeek('Jumat',5),
    DayOfWeek('Sabtu',6),
    DayOfWeek('Minggu',1),
  ];

  int? selectedDay;
  String selectedTime = '';

  late ApiService apiService;



  Future<void> _edit(
      BuildContext context,
      ) async {
    ColorFontUtil.showLoading(context);

    final response = await apiService.updateSch(widget.sch.id.toString(),selectedDay.toString(), selectedTime);

    if (!context.mounted) return;
    Navigator.pop(context);

    if (response is DefaultResponse) {
      if (response.error) {
        if (context.mounted) {
          _showSnackBar(response.message);
        }
      } else {
        if (!context.mounted) return;
        _showSnackBar('Jadwal berhasil diubah');
        Navigator.pop(context, 's');

      }
    } else {
      if (!context.mounted) return;
      _showSnackBar(response.toString());
    }
  }

  Future<void> _delete(
      BuildContext context,
      ) async {
    ColorFontUtil.showLoading(context);

    final response = await apiService.deleteSch(widget.sch.id.toString());

    if (!context.mounted) return;
    Navigator.pop(context);

    if (response is DefaultResponse) {
      if (response.error) {
        if (context.mounted) {
          _showSnackBar(response.message);
        }
      } else {
        if (!context.mounted) return;
        _showSnackBar('Berhasil dihapus');
        Navigator.pop(context, 's');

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

  Future<void> showTime() async {
    final TimeOfDay? picked = await showTimePicker(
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
      context: context, initialTime: TimeOfDay.now(),

    );
    if (picked != null) {
      selectedTime = "${picked.hour}:${picked.minute}";
      _time.text = selectedTime;
    }
  }

  @override
  void initState() {
    apiService = ApiService();

    setState(() {
      selectedDay = widget.sch.dayOfWeek;
      selectedTime = widget.sch.time;
      _time.text = widget.sch.time;
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: Column(children: [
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
              'Tambah Jadwal',
              style: TextStyle(
                fontSize: 16,
                fontFamily: ColorFontUtil.poppins,
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: DropdownButtonFormField(
            value: selectedDay,
            dropdownColor: Colors.white,
            hint: Text('Pilih Hari', style: TextStyle(
              fontSize: 14,
              fontFamily: ColorFontUtil.poppins,
            ),),
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.black12,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.black12,
                ),
              ),


            ), items: days.map((e) => DropdownMenuItem(

            value: e.id,
            child: Text(e.dayOfWeek, style: TextStyle(
              fontFamily: ColorFontUtil.poppins,
              fontSize: 14
            ),),
          )).toList(), onChanged: (value) {
              setState(() {
                selectedDay = value!;
              });
          },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            readOnly: true,
            controller: _time,
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.black12,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: Colors.black12,
                ),
              ),
              hintText: 'Waktu',
              hintStyle: TextStyle(
                fontSize: 14,
                fontFamily: ColorFontUtil.poppins,
              ),

            ),
            onTap: () async {
              await showTime();
            },
          ),
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomButton(onTap: () async{
            if (selectedDay == null || selectedTime.isEmpty) {
              _showSnackBar('Harap isi semua field');
              return;
            }
            await _edit(context);
          }, text: 'Simpan'),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomButton(onTap: () async{
            await _delete(context);
          }, text: 'Hapus'),
        )
      ],)),
    );
  }
}
