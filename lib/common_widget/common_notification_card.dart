import 'package:agrow_fresh/Utils/phoneResponsive.dart';
import 'package:flutter/material.dart';


class NotificationTile extends StatelessWidget {
  final String title;
  final String description;
  final String time;
  final IconData icon;
  final Color iconBgColor;
  final bool isRead;
  final PhoneResponsive res;

  const NotificationTile({
    super.key,
    required this.title,
    required this.description,
    required this.time,
    required this.icon,
    required this.iconBgColor,
    required this.res,
    this.isRead = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: res.h(12)),
      padding: EdgeInsets.all(res.w(12)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(res.w(15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// --- ICON SECTION ---
          Container(
            height: res.w(48),
            width: res.w(48),
            decoration: BoxDecoration(
              color: iconBgColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(res.w(12)),
            ),
            child: Icon(
              icon,
              color: iconBgColor,
              size: res.sp(24),
            ),
          ),
          SizedBox(width: res.w(12)),

          /// --- TEXT CONTENT ---
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: res.sp(14),
                          color: Colors.black,
                        ),
                      ),
                    ),
                    if (!isRead)
                      CircleAvatar(
                        radius: res.w(4),
                        backgroundColor: const Color(0xFF8DB022), // Theme Green
                      ),
                  ],
                ),
                SizedBox(height: res.h(2)),
                Text(
                  time,
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: res.sp(11),
                  ),
                ),
                SizedBox(height: res.h(6)),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: res.sp(13),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}