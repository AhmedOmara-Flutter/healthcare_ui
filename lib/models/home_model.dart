Map<String, dynamic> data = {
  "data": [
    {
      "imageUrl": "female-doctor-hospital.jpg",
      "name": "Dr. Helena Mcneil",
      "rating": 4.2,
      "specialty": "General Practitioner",
    },
    {
      "imageUrl": "doctor-with-his-arms-crossed-white-background.jpg",
      "name": "Dr. Ethan Carter",
      "rating": 4.8,
      "specialty": "Dentist",
    },
    {
      "imageUrl": "portrait-candid-male-doctor.jpg",
      "name": "Dr. Olivia Bennett",
      "rating": 4.6,
      "specialty": "Dermatologist",
    },
  ],
};

class DoctorModel {
  List<Data>? data;

  DoctorModel({this.data});

  DoctorModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? imageUrl;
  String? name;
  double? rating;
  String? specialty;

  Data({this.imageUrl, this.name, this.rating, this.specialty});

  Data.fromJson(Map<String, dynamic> json) {
    imageUrl = json['imageUrl'];
    name = json['name'];
    rating = json['rating'];
    specialty = json['specialty'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['imageUrl'] = this.imageUrl;
    data['name'] = this.name;
    data['rating'] = this.rating;
    data['specialty'] = this.specialty;
    return data;
  }
}
