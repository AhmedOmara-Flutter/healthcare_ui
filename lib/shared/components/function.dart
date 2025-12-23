import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../models/home_model.dart';
import '../styles/colors.dart';

Widget iconButton({required VoidCallback onPressed, required IconData icon}) {
  return Container(
    decoration: BoxDecoration(
      color: ColorManager.white,
      shape: BoxShape.circle,
    ),
    child: IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: 25.0),
      padding: EdgeInsets.all(15.0),
    ),
  );
}

TextStyle style() {
  return GoogleFonts.habibi(
    fontWeight: FontWeight.w500,
    fontSize: 35.0,
    height: 0.0,
  );
}

Widget sectionHeaderRow({
  required String text,
  required VoidCallback onPressed,
}) {
  return Padding(
    padding: const EdgeInsets.only(left: 20.0, right: 10.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(text, style: TextStyle(fontSize: 20.0)),
        TextButton(
          onPressed: onPressed,
          child: Text('View All', style: TextStyle(color: ColorManager.blue)),
        ),
      ],
    ),
  );
}

Widget categoryCard({required String text, required String image}) {
  return Container(
    width: 140.0,
    decoration: BoxDecoration(
      color: ColorManager.white,
      borderRadius: BorderRadius.circular(20.0),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image(image: AssetImage(image), height: 90.0, width: 90.0),
        SizedBox(height: 5.0),
        Text(text, style: TextStyle(fontSize: 18.0)),
      ],
    ),
  );
}

Widget filterChip({
  required String text,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 15.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: isSelected ? ColorManager.blue : ColorManager.white,
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: isSelected == true ? ColorManager.white : ColorManager.black,
          ),
        ),
      ),
    ),
  );
}

class DoctorCard extends StatelessWidget {
  final Data? data;
  final String? name;
  final String? specialty;
  final double? rating;
  final String? imageUrl;
  final VoidCallback onTap;
  final VoidCallback onButtonTap;

  const DoctorCard({
    super.key,
    this.name,
    this.specialty,
    this.rating,
    this.imageUrl,
    required this.data,
    required this.onTap,
    required this.onButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 160.0,
        margin: EdgeInsets.symmetric(horizontal: 20.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.0),
          color: ColorManager.white,
        ),
        child: Row(
          children: [
            Container(
              margin: EdgeInsets.only(left: 8.0, top: 8.0, bottom: 8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.0),
                border: Border.all(color: ColorManager.grey),
              ),

              clipBehavior: Clip.antiAliasWithSaveLayer,
              height: double.infinity,
              width: 130.0,
              child: ClipRRect(
                clipBehavior: Clip.antiAliasWithSaveLayer,
                borderRadius: BorderRadius.circular(20.0),

                child: Image.asset(
                  'images/${data!.imageUrl}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${data!.name}',
                              style: TextStyle(fontSize: 16.0),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.yellow.shade600,
                                  size: 16.0,
                                ),
                                SizedBox(width: 3.0),
                                Text(
                                  '${data!.rating}',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Text(
                          '${data!.specialty}',
                          style: TextStyle(
                            color: ColorManager.darkGrey,
                            fontSize: 14.0,
                          ),
                        ),
                        SizedBox(height: 10.0),
                        Row(
                          children: [
                            Icon(
                              Icons.watch_later_outlined,
                              color: ColorManager.black,
                            ),
                            SizedBox(width: 5.0),
                            Text(
                              '09:00 am - 02:00 pm',
                              style: TextStyle(color: ColorManager.black),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          flex: 2,
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10.0),

                            child: MaterialButton(
                              onPressed: onButtonTap,
                              height: 50.0,
                              color: ColorManager.blue,
                              child: Text(
                                'Book Now',
                                style: TextStyle(
                                  color: ColorManager.white,
                                  fontSize: 17.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10.0),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: ColorManager.grey,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadiusGeometry.circular(10.0),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(10.0),
                              child: MaterialButton(
                                clipBehavior: Clip.antiAliasWithSaveLayer,
                                height: 50.0,
                                onPressed: () {},
                                color: ColorManager.white,
                                child: Icon(
                                  Icons.chat_outlined,
                                  color: ColorManager.darkGrey,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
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

Widget timePicker({
  required String text,
  required bool isSelected,
  required VoidCallback onTap,
}) {
  return Container(
    margin: EdgeInsets.symmetric(vertical: 30.0),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10.0),
      color: isSelected ? ColorManager.blue : ColorManager.white,
    ),
    padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
    child: InkWell(
      onTap: onTap,
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? ColorManager.white : ColorManager.black,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
