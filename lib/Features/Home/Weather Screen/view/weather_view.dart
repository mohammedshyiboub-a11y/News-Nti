import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/Wediget/custom_nav_bar.dart';
import '../../../../../Core/Wediget/dafault_Btn.dart';
import 'wediget/weather_detail_item.dart';
import 'wediget/weather_header.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: CustomNavBar(
        currentIndex: 3,
        onTap: (index) {},
      ),
      body: SafeArea(
        child: Column(
          children: [
            const WeatherHeader(
              userName: 'mohammed shyiboub',
              weather: 'Sunny',
              temp: '32',
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 35.h),
                      Text(
                        'Cairo - EG',
                        style: TextStyle(
                          fontSize: 42.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 35.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '27',
                            style: TextStyle(
                              fontSize: 90.sp,
                              fontWeight: FontWeight.bold,
                              height: 1,
                            ),
                          ),
                          Icon(
                            Icons.wb_sunny_rounded,
                            color: Colors.amber,
                            size: 100.sp,
                          ),
                        ],
                      ),
                      SizedBox(height: 25.h),
                      Text(
                        'Clear - Clear Sky',
                        style: TextStyle(
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Feels like 28',
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: Colors.black54,
                        ),
                      ),
                      SizedBox(height: 70.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          WeatherDetailItem(
                            icon: Icons.thermostat,
                            value: '72°',
                            label: 'Fahrenheit',
                          ),
                          WeatherDetailItem(
                            icon: Icons.air,
                            value: '134 mp/h',
                            label: 'Pressure',
                          ),
                        ],
                      ),
                      SizedBox(height: 40.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          WeatherDetailItem(
                            icon: Icons.wb_sunny_outlined,
                            value: '0.2',
                            label: 'UV Index',
                          ),
                          WeatherDetailItem(
                            icon: Icons.water_drop_outlined,
                            value: '48%',
                            label: 'Humidity',
                          ),
                        ],
                      ),
                      SizedBox(height: 90.h),
                      Center(
                        child: CustomBtn(
                          width: 290.w,
                          text: 'Change Location',
                          onTap: () {},
                        ),
                      ),
                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
