import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../layout/healthcare_layout.dart';
import '../shared/styles/colors.dart';

class HealthcareOnboarding extends StatelessWidget {
  const HealthcareOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.blue,
        systemOverlayStyle: SystemUiOverlayStyle(
          systemNavigationBarColor: ColorManager.blue,
          statusBarColor: ColorManager.blue,
        ),
      ),
      backgroundColor: ColorManager.blue,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Image.asset('images/Adobe Express - file.png'),
                SizedBox(height: 20.0),
                Text('Your Health,', style: style()),
                Text('One Tap Away', style: style()),
                SizedBox(height: 15.0),
                Text(
                  'find trusted doctors and book an appointments\nin seconds anytime, anywhere   ',
                  style: TextStyle(color: ColorManager.white, fontSize: 15.0),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30.0),
              padding: EdgeInsets.symmetric(vertical: 8.0),
              decoration: BoxDecoration(
                color: ColorManager.white,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HealthcareHomeLayout(),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Get started',
                      style: GoogleFonts.habibi(fontSize: 25.0),
                    ),
                    Container(
                      margin: const EdgeInsets.only(right: 8.0, left: 60.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      clipBehavior: Clip.antiAliasWithSaveLayer,
                      child: Container(
                        color: ColorManager.black,
                        padding: EdgeInsets.all(20.0),
                        child: Icon(
                          Icons.arrow_forward_outlined,
                          color: ColorManager.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

TextStyle style() {
  return GoogleFonts.habibi(
    color: ColorManager.white,
    fontSize: 45.0,
    fontWeight: FontWeight.bold,
  );
}
