import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooha/utils/constants/app_images.dart';
import '../model/dummy_user.dart';

// class UserCard extends StatelessWidget {
//   final double height;
//   final double width;
//   final DummyUser user;
//   final bool? isLike;
//
//   const UserCard({
//     super.key,
//     required this.height,
//     required this.width,
//     required this.user,
//     this.isLike = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: height * 0.62,
//       width: width * 0.82,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(width * 0.05),
//         border: Border.all(color: Color(0xFFE91E63), width: 2), // pink border
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(width * 0.042),
//         child: Stack(
//           children: [
//             Image.asset(
//               user.image,
//               fit: BoxFit.cover,
//               height: double.infinity,
//               width: double.infinity,
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.center,
//                   end: Alignment.bottomCenter,
//                   colors: [
//                     Colors.transparent,
//                     Colors.black.withOpacity(0.4),
//                     Colors.black.withOpacity(0.7),
//                     Colors.black.withOpacity(0.95),
//                   ],
//                 ),
//               ),
//             ),
//              Positioned(
//                     bottom: height * 0.05,
//                     left: width * 0.05,
//                     right: width * 0.05,
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           '${user.name}, ${user.age}',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: width * 0.055,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         isLike == true
//                             ? const SizedBox()
//                             :  SvgPicture.asset(
//                           user.zodiacIcon,
//                         ),
//                       ],
//                     ),
//                   ),
//             isLike == true
//                 ? const SizedBox()
//                 : Positioned(
//                     top: height * 0.02,
//                     right: width * 0.03,
//                     child: SvgPicture.asset(
//                       AppImages.zodiacLogo,
//                     ),
//                   )
//           ],
//         ),
//       ),
//     );
//   }
// }

class UserCard extends StatelessWidget {
  final double height;
  final double width;
  final DummyUser user;
  final bool? isLike;

  const UserCard({
    super.key,
    required this.height,
    required this.width,
    required this.user,
    this.isLike = false,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(width * 0.05);
    final gradient = LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      stops: const [0.0, 0.29, 0.63, 1.0],
      colors: const [
        Color(0xFF5F3AFF),
        Color(0xFFFC5E9B),
        Color(0xFF5F3AFF),
        Color(0xFFFC5E9B),
      ],
    );

    return Container(
      height: height * 0.62,
      width: width * 0.82,
      decoration: isLike == true
          ? null
          : BoxDecoration(
              borderRadius: borderRadius,
              gradient: gradient,
            ),
      padding: const EdgeInsets.all(2), // this is the "border" thickness
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: borderRadius.subtract(
            const BorderRadius.all(Radius.circular(2)),
          ),
        ),
        child: ClipRRect(
          borderRadius: borderRadius.subtract(
            const BorderRadius.all(Radius.circular(2)),
          ),
          child: Stack(
            children: [
              Image.asset(
                user.image,
                fit: BoxFit.cover,
                height: double.infinity,
                width: double.infinity,
              ),
              isLike == true
                  ? const SizedBox()
                  : Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.center,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.4),
                            Colors.black.withOpacity(0.7),
                            Colors.black.withOpacity(0.95),
                          ],
                        ),
                      ),
                    ),
              if (isLike != true)
                Positioned(
                  bottom: height * 0.05,
                  left: width * 0.05,
                  right: width * 0.05,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${user.name}, ${user.age}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.055,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      SvgPicture.asset(
                        user.zodiacIcon,
                      ),
                    ],
                  ),
                ),
              if (isLike != true)
                Positioned(
                  top: height * 0.02,
                  right: width * 0.03,
                  child: SvgPicture.asset(
                    AppImages.zodiacLogo,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
