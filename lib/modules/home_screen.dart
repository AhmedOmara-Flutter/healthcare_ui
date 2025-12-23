import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import '../models/home_model.dart';
import '../shared/components/function.dart';
import '../shared/styles/colors.dart';
import 'doctor_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DoctorModel? doctorModel;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    doctorModel = DoctorModel.fromJson(data);
  }

  List categoryCardDetails = [
    ['images/check-mark.png', 'Check-up'],
    ['images/dental-care.png', 'Dental'],
    ['images/heart.png', 'Cardiac'],
  ];
  List filterChipDetails = [
    ['All doctors', true],
    ['General Practitioners', false],
    ['Cardiologists', false],
    ['Dermatologists', false],
    ['Dentists', false],
    ['Neurologists', false],
  ];

  void isSelectedPressed(int index) {
    setState(() {
      for (int i = 0; i < filterChipDetails.length; i++) {
        filterChipDetails[i][1] = false;
      }
    });
    filterChipDetails[index][1] = true;
    print(filterChipDetails[index][1]);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: BouncingScrollPhysics(),
      child: Container(
        color: ColorManager.grey,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Hello,', style: style()),
                      Text('Chelo F.', style: style()),
                    ],
                  ),
                  Row(
                    children: [
                      iconButton(
                        onPressed: () {},
                        icon: Icons.notifications_none_outlined,
                      ),
                      SizedBox(width: 10.0),
                      iconButton(onPressed: () {}, icon: Icons.search),
                    ],
                  ),
                ],
              ),
            ),
            sectionHeaderRow(text: 'Categories', onPressed: () {}),
            SizedBox(
              height: 140.0,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => categoryCard(
                  text: categoryCardDetails[index][1],
                  image: categoryCardDetails[index][0],
                ),
                separatorBuilder: (context, index) => SizedBox(width: 10.0),
                itemCount: categoryCardDetails.length,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20.0, bottom: 10.0),
              child: sectionHeaderRow(text: 'Our doctors', onPressed: () {}),
            ),
            SizedBox(
              height: 40.0,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                physics: BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => filterChip(
                  text: filterChipDetails[index][0],
                  isSelected: filterChipDetails[index][1],
                  onTap: () {
                    isSelectedPressed(index);
                  },
                ),
                separatorBuilder: (context, index) => SizedBox(width: 10.0),
                itemCount: filterChipDetails.length,
              ),
            ),
            SizedBox(height: 20.0),
            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) => DoctorCard(
                data: doctorModel!.data![index],
                onButtonTap: () {
                  PersistentNavBarNavigator.pushNewScreen(
                    context,
                    screen: DoctorDetails(data: doctorModel!.data![index]),
                    withNavBar: false,
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
                onTap: () {
                  PersistentNavBarNavigator.pushNewScreen(
                    context,
                    screen: DoctorDetails(data: doctorModel!.data![index]),
                    withNavBar: false,
                    pageTransitionAnimation: PageTransitionAnimation.cupertino,
                  );
                },
              ),
              separatorBuilder: (context, index) => SizedBox(height: 10.0),
              itemCount: doctorModel!.data!.length,
            ),
          ],
        ),
      ),
    );
  }
}
