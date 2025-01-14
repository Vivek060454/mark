// import 'package:flutter/material.dart';
// import 'package:flutter_sizer/flutter_sizer.dart';
// import 'package:mark_app/utils/app_colors.dart';
//
// import 'app_text.dart';
//
// class ReadMoreText extends StatefulWidget {
//   final String text;
//   final int maxLines;
//   final Color? color;
//   final FontWeight? fontWeight;
//   final double? fontSize;
//
//   const ReadMoreText(
//       {super.key,
//       required this.text,
//       this.maxLines = 3,
//       this.color,
//       this.fontWeight,
//       this.fontSize});
//
//   @override
//   _ReadMoreTextState createState() => _ReadMoreTextState();
// }
//
// class _ReadMoreTextState extends State<ReadMoreText> {
//   bool _isExpanded = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppText(
//           text: widget.text,
//           maxLines: _isExpanded ? 10000 : widget.maxLines,
//           // Collapse based on the passed maxLines
//           overflow: TextOverflow.ellipsis,
//           // Show '...' when the text overflows
//
//           fontSize: widget.fontSize,
//           fontWeight: widget.fontWeight,
//           color: widget.color,
//         ),
//         SizedBox(height: 3.dp),
//         GestureDetector(
//           onTap: () {
//             setState(() {
//               _isExpanded = !_isExpanded; // Toggle the expanded/collapsed state
//             });
//           },
//           child: AppText(
//             text: _isExpanded ? 'Read Less' : 'Read More',
//             color: Colors.blue,
//             fontSize: 11.dp,
//           ),
//         ),
//       ],
//     );
//   }
// }
