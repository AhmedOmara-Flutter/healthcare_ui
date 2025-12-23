import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/home_model.dart';
import '../shared/components/function.dart';
import '../shared/styles/colors.dart';

class DoctorDetails extends StatefulWidget {
  final Data? data;

  const DoctorDetails({super.key, this.data});

  @override
  State<DoctorDetails> createState() => _DoctorDetailsState();
}

class _DoctorDetailsState extends State<DoctorDetails> {
  final DatePickerController dateController = DatePickerController();
  final TextEditingController textEditingController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  DateTime? selectedDate;
  String? selectedTime;
  late String formatedDate = DateFormat('dd MMM yyyy').format(selectedDate!);

  List times = [
    ['10:00 am', false],
    ['12:00 pm', false],
    ['02:00 pm', false],
    ['03:00 pm', false],
    ['06:00 pm', false],
  ];

  alertDialog(context) {
    if (selectedDate == null) {
      // المستخدم لسه مختارش تاريخ
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Missing Date"),
          content: const Text("Please select a date before booking."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } else {
      return showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: ColorManager.grey,
          title: Center(
            child: Text('Your data is :', style: GoogleFonts.habibi()),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Date is : $formatedDate', style: GoogleFonts.habibi()),
              Text('Time is : $selectedTime', style: GoogleFonts.habibi()),
              Text(
                'Content is : ${textEditingController.text}',
                style: GoogleFonts.habibi(),
              ),
            ],
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Scaffold(
        appBar: AppBar(toolbarHeight: 0.0),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    iconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icons.arrow_back,
                    ),
                    Column(
                      children: [
                        Text('Today', style: TextStyle(fontSize: 15.0)),
                        Text(
                          'May 10, 2025',
                          style: TextStyle(
                            fontSize: 17.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    iconButton(onPressed: () {}, icon: Icons.menu),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20.0),
                  child: Text(
                    'Appointment',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 40.0,
                    ),
                  ),
                ),
                Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 130.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.0),
                        color: ColorManager.white,
                      ),
                      child: Row(
                        children: [
                          Container(
                            margin: EdgeInsets.only(
                              left: 8.0,
                              top: 8.0,
                              bottom: 8.0,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.0),
                              border: Border.all(color: ColorManager.darkGrey),
                            ),
                            clipBehavior: Clip.antiAliasWithSaveLayer,
                            height: double.infinity,
                            width: 120.0,
                            child: ClipRRect(
                              clipBehavior: Clip.antiAliasWithSaveLayer,
                              borderRadius: BorderRadius.circular(20.0),
                              child: Image.asset(
                                'images/${widget.data!.imageUrl}',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '${widget.data!.name}',
                                    style: TextStyle(
                                      fontSize: 19.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 5.0),
                                  Text(
                                    '${widget.data!.specialty}',
                                    style: TextStyle(
                                      color: ColorManager.darkGrey,
                                      fontSize: 15.0,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 15.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.yellow.shade600,
                            size: 20.0,
                          ),
                          SizedBox(width: 3.0),
                          Text(
                            '${widget.data!.rating}',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 15.0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15.0),
                  child: Text(
                    'Appointment slot',
                    style: TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Column(
                  children: [
                    DatePicker(
                      DateTime.now(),
                      height: 90.0,
                      //initialSelectedDate: DateTime.now(),
                      selectionColor: ColorManager.blue,
                      selectedTextColor: ColorManager.white,
                      controller: dateController,
                      onDateChange: (date) {
                        dateController.animateToDate(date);
                        selectedDate = date;
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: 100.0,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => timePicker(
                      text: times[index][0],
                      isSelected: times[index][1],
                      onTap: () {
                        setState(() {});
                        for (int i = 0; i < times.length; i++) {
                          times[i][1] = false;
                        }
                        times[index][1] = true;
                        selectedTime = times[index][0];
                      },
                    ),
                    separatorBuilder: (context, index) => SizedBox(width: 10.0),
                    itemCount: times.length,
                  ),
                ),
                Text(
                  'Reason for doctor\'s visit',
                  style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w600),
                ),
                Container(
                  margin: EdgeInsets.symmetric(vertical: 15.0),
                  height: 100.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    color: ColorManager.white,
                  ),
                  child: TextFormField(
                    controller: textEditingController,

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return '';
                      }
                      return null;
                    },

                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.all(10.0),
                      border: InputBorder.none,
                      hintText: 'Describe your symptoms & complaints ',
                      hintStyle: TextStyle(
                        color: ColorManager.darkGrey,
                        fontSize: 15.0,
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(10.0),
                        child: MaterialButton(
                          onPressed: () {
                            // textEditingController.clear();
                            // print(textEditingController.text);
                            // print(selectedDate);
                            // print(selectedTime);
                            if (formKey.currentState!.validate()) {
                              alertDialog(context);
                              selectedDate != null;
                            }
                          },
                          height: 60.0,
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
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
