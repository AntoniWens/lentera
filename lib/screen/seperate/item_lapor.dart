import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lentera/ColorFontUtil.dart';
import 'package:lentera/api/response/orders_response.dart';
import 'package:lentera/configuration.dart';
import 'package:lentera/provider/home_provider.dart';
import 'package:maps_launcher/maps_launcher.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ItemLapor extends StatelessWidget {
  const ItemLapor({super.key, required this.data, required this.onTap});

  final OrderData data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(16),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha(50),
              spreadRadius: 0.2,
              blurRadius: 0.5,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            Image.asset('assets/images/pin.jpg', width: 40, height: 40),
            SizedBox(width: 8),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Laporan Sampah',
                          style: TextStyle(
                            fontFamily: ColorFontUtil.poppins,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                        Provider.of<HomeProvider>(context, listen: false).role ==
                                '0'
                            ? Text(
                              data.name,
                              style: TextStyle(
                                fontFamily: ColorFontUtil.poppins,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            )
                            : SizedBox(),
                        Provider.of<HomeProvider>(context, listen: false).role ==
                                '0'
                            ? Text(
                              data.phone,
                              style: TextStyle(
                                fontFamily: ColorFontUtil.poppins,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            )
                            : SizedBox(),
                        GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.white,
                              builder: (context) {
                                return Padding(
                                  padding: const EdgeInsets.all(24.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Laporan Sampah',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontFamily: ColorFontUtil.poppins,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        data.createdAt,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontFamily: ColorFontUtil.poppins,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black45,
                                        ),
                                      ),
                                      SizedBox(height: 16,),
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: CachedNetworkImage(
                                          imageUrl:
                                              '${Configuration.laporUrl}${data.lapor!.image}',
                                          placeholder:
                                              (_, __) => Image.asset(
                                                'assets/images/placeholder.jpg',
                                                fit: BoxFit.fill,
                                              ),
                                          errorWidget: (_,__,___) => Image.asset(
                                            'assets/images/placeholder.jpg',
                                            fit: BoxFit.fill,
                                          ),
                                          fit: BoxFit.fill,
                                          width: double.infinity,
                                          height: 150,
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  data.lapor?.address ?? '',
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontFamily: ColorFontUtil.poppins,
                                                    fontWeight: FontWeight.w400,
                                                    color: Colors.black45,
                                                  ),
                                                ),
                                              ),
                                              IconButton(onPressed: () {
                                                openMapWithCoords(data.lapor!.latitude, data.lapor!.longitude);
                                              }, icon: Icon(Icons.map_sharp))
                                            ],
                                          ),
                                          Text(
                                            'Note : ${data.lapor?.note ?? ''}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontFamily: ColorFontUtil.poppins,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.black45,
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Text(
                            'Klik untuk melihat detail laporan sampah',
                            style: TextStyle(
                              fontFamily: ColorFontUtil.poppins,
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: ColorFontUtil.blue,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          data.createdAt,
                          style: TextStyle(
                            fontFamily: ColorFontUtil.poppins,
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            color: Colors.black38,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: data.status == 0 ? Colors.grey : ColorFontUtil.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      data.status == 0 ? 'Pending' : 'Selesai',
                      style: TextStyle(
                        fontFamily: ColorFontUtil.poppins,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> openMapWithCoords(String lat, String lng) async {
    MapsLauncher.launchCoordinates(double.parse(lat), double.parse(lng));
  }
}
