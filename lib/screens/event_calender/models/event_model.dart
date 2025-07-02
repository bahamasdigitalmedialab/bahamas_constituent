import 'eventdetail_model.dart';

class EventDetailModel {
  int? status;
  String? statusText;
  String? message;
  Data? data;
  int? exeTime;

  EventDetailModel(
      {this.status, this.statusText, this.message, this.data, this.exeTime});

  EventDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusText = json['statusText'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    exeTime = json['exeTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['statusText'] = statusText;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['exeTime'] = exeTime;
    return data;
  }
}

class Data {
  EventDetails? event;
  List<FeedbackSummary>? feedbackSummary;

  Data({this.event, this.feedbackSummary});

  Data.fromJson(Map<String, dynamic> json) {
    event = json['event'] != null ? EventDetails.fromJson(json['event']) : null;
    if (json['feedback_summary'] != null) {
      feedbackSummary = <FeedbackSummary>[];
      json['feedback_summary'].forEach((v) {
        feedbackSummary!.add(FeedbackSummary.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (event != null) {
      data['event'] = event!.toJson();
    }
    if (feedbackSummary != null) {
      data['feedback_summary'] =
          feedbackSummary!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}



// class Percentages {
//   int? excellent;
//   int? good;
//   int? average;
//   int? poor;
//   int? speakerPresentations;
//   int? networkingOpportunities;
//   int? venueArrangements;
//   int? otherTextBox;
//   int? yes;
//   int? no;
//
//   Percentages(
//       {this.excellent,
//         this.good,
//         this.average,
//         this.poor,
//         this.speakerPresentations,
//         this.networkingOpportunities,
//         this.venueArrangements,
//         this.otherTextBox,
//         this.yes,
//         this.no});
//
//   Percentages.fromJson(Map<String, dynamic> json) {
//     excellent = json['Excellent'];
//     good = json['Good'];
//     average = json['Average'];
//     poor = json['Poor'];
//     speakerPresentations = json['Speaker Presentations'];
//     networkingOpportunities = json['Networking Opportunities'];
//     venueArrangements = json['Venue & arrangements'];
//     otherTextBox = json['Other (Text Box)'];
//     yes = json['Yes'];
//     no = json['No'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Excellent'] = this.excellent;
//     data['Good'] = this.good;
//     data['Average'] = this.average;
//     data['Poor'] = this.poor;
//     data['Speaker Presentations'] = this.speakerPresentations;
//     data['Networking Opportunities'] = this.networkingOpportunities;
//     data['Venue & arrangements'] = this.venueArrangements;
//     data['Other (Text Box)'] = this.otherTextBox;
//     data['Yes'] = this.yes;
//     data['No'] = this.no;
//     return data;
//   }
// }
