import 'package:flutter/material.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class OrderTrackingWidget extends StatelessWidget {
  final List<TrackerData> trackerData;

  const OrderTrackingWidget({Key? key, required this.trackerData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: NeverScrollableScrollPhysics(),
      itemCount: trackerData.length,
      itemBuilder: (context, index) {
        final data = trackerData[index];
        final isLast = index == trackerData.length - 1;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 15,
                  height: 15,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: data.date.isNotEmpty
                        ? Colors.green
                        : Colors.grey, // Mark step as completed
                  ),
                  // child: Icon(Icons.check, size: 14, color: Colors.white),
                ),
                if (!isLast)
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 5),
                    width: 2,
                    height: 50,
                    color: data.date.isNotEmpty
                        ? Colors.green
                        : Colors.grey, // Vertical line
                  ),
              ],
            ),
            SizedBox(width: 10),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTexts.fw4fz4(data.title, fontSize: 12),
                  SizedBox(
                    width: 12,
                  ),
                  AppTexts.fw4fz4(
                    data.date.isNotEmpty ? data.date : "Pending",
                    fontSize: 10,
                  ),
                  if (data.trackerDetails.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                        data.trackerDetails.join(", "),
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class TrackerData {
  final String title;
  final String date;
  final List<String> trackerDetails;

  TrackerData({
    required this.title,
    required this.date,
    this.trackerDetails = const [],
  });
}

// Example Usage
