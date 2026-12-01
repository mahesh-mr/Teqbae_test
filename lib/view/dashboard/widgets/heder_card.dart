// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:teqbae_test/core/constants/assets/const_svg.dart';
// import 'package:teqbae_test/core/themes/color/color_theme_genarator.dart';
// import 'package:teqbae_test/core/themes/text/app_text.dart';
// import 'package:teqbae_test/core/utils/mesurements.dart';
// import 'package:teqbae_test/core/utils/ui_utils.dart';

// class CustomHomeTopHeaderWidget extends StatelessWidget {
//   const CustomHomeTopHeaderWidget({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       // color: Colors.red,
//       height: 270.rh(context),
//       width: double.infinity,
//       child: Stack(
//         children: [
//           //* Header background paint
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: CustomPaint(
//               size: Size(
//                 MediaQuery.of(context).size.width,
//                 //250
//                 250.rh(context),
//               ),
//               painter: HeaderPainter(
//                 gradient: LinearGradient(
//                   stops: const [0, 0.22],
//                   begin: Alignment.bottomCenter,
//                   end: Alignment.topCenter,
//                   colors: [context.homeframeColor, context.homeradinatColor],
//                 ),
//               ),
//             ),
//           ),
//           //* Profile information and location
//           Positioned(
//             top: 100.rh(context),
//             left: 0,
//             right: 0,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 UiUtils.textWidgetCard(
//                   title: "Hi $userName",
//                   context: context,
//                   color: context.buttonForegroundColor,
//                   styleType: TextStyleType.headline2,
//                 ),
//                 UiUtils.textWidgetCard(
//                   title: userPosition,
//                   context: context,
//                   color: context.buttonForegroundColor,
//                   fw: FontWeight.normal,
//                   styleType: TextStyleType.subtitle3,
//                 ),
//                 SizedBox(height: 5.rh(context)),
//                 // Consumer<HomeLocationProvider>(
//                 //   builder: (context, locationProvider, _) {
//                 //     if (locationProvider.homeLoading) {
//                 //       return Center(
//                 //         child: LoadingAnimationWidget.staggeredDotsWave(
//                 //           color: context.buttonForegroundColor,
//                 //           size: 20.rf(context),
//                 //         ),
//                 //       );
//                 //     }

//                 //     final locationText = locationProvider.isHomeLocationFetched
//                 //         ? (locationProvider.subLocality.isNotEmpty
//                 //               ? locationProvider.subLocality
//                 //               : locationProvider.locality.isNotEmpty
//                 //               ? locationProvider.locality
//                 //               : locationProvider.dist.isNotEmpty
//                 //               ? locationProvider.dist
//                 //               : "Location not found")
//                 //         : "Tap to get location";

//                 //     return Row(
//                 //       mainAxisAlignment: MainAxisAlignment.center,
//                 //       children: [
//                 //         UiUtils.getSvg(
//                 //           ConstSvgIcons.location,
//                 //           height: 12.rf(context),
//                 //           color: context.buttonForegroundColor,
//                 //         ),
//                 //         SizedBox(width: 5.rw(context)),
//                 //         GestureDetector(
//                 //           onTap: () {
//                 //             Provider.of<HomeLocationProvider>(
//                 //               context,
//                 //               listen: false,
//                 //             ).refreshHomeLocation(context);
//                 //           },
//                 //           child: UiUtils.textWidgetCard(
//                 //             color: context.buttonForegroundColor,
//                 //             styleType: TextStyleType.subtitle3,
//                 //             title: locationText,
//                 //             context: context,
//                 //           ),
//                 //         ),
//                 //       ],
//                 //     );
//                 //   },
//                 // ),
//               ],
//             ),
//           ),

//           //* Notification icon
//           //* Profile icon
//           Positioned(
//               top: 185.rh(context),
//               left: 185.rw(context),
//               child:
//                   // Consumer<SettingsProfileImageProvider>(
//                   //   builder: (context, provider, _) {
//                   //  return
//                   Container(
//                 width: 86.rf(context),
//                 height: 86.rf(context),
//                 //decoration: _hasValidProfilePicture(provider)

//                 child: ClipOval(
//                     child: Center(
//                   child: CircleAvatar(
//                     backgroundColor: context.homeframeColor,
//                     radius: 40.rf(context),
//                     child: UiUtils.getSvg(ConstSvgIcons.profile,
//                         height: 70.rf(context)),
//                   ),
//                   // UiUtils.getSvg(
//                   //   ConstSvgIcons.profile,
//                   //   width: 70.rh(context),
//                   //   height: 70.rh(context),
//                   // ),
//                 )),
//               )
//               //   },
//               // ),

//               //  CircleAvatar(
//               //   backgroundColor: context.homeframeColor,
//               //   radius: 40.rf(context),
//               //   child: UiUtils.getSvg(
//               //     ConstSvgIcons.profile,
//               //     height: 70.rf(context),
//               //   ),
//               // ),
//               ),
//         ],
//       ),
//     );
//   }

//   // ─── State-aware image builder ───────────────────────────────────────────────

//   // static Widget _buildProfileImage(
//   //   BuildContext context,
//   //   SettingsProfileImageProvider provider,
//   // ) {
//   //   final response = provider.profileViewImageResponse;

//   //   //! LOADING / INITIAL — show shimmer to avoid flash
//   //   if (response.status == ApiStatus.initial ||
//   //       response.status == ApiStatus.loading) {
//   //     return CustomShimmer(
//   //       borderRadius: 70,
//   //       height: 70.rf(context),
//   //       width: 70.rf(context),
//   //     );
//   //   }

//   //   //! LOADED — valid network image
//   //   if (_hasValidProfilePicture(provider)) {
//   //     return UiUtils.getNetworkImage(
//   //       provider.profileNetworkImageUrl!,
//   //       fit: BoxFit.cover,
//   //       width: 70.rf(context),
//   //       height: 70.rf(context),
//   //     );
//   //   }

//   //   //! LOADED — no image, show placeholder
//   //   return Center(
//   //     child: CircleAvatar(
//   //       backgroundColor: context.homeframeColor,
//   //       radius: 40.rf(context),
//   //       child: UiUtils.getSvg(ConstSvgIcons.profile, height: 70.rf(context)),
//   //     ),
//   //     // UiUtils.getSvg(
//   //     //   ConstSvgIcons.profile,
//   //     //   width: 70.rh(context),
//   //     //   height: 70.rh(context),
//   //     // ),
//   //   );
//   // }

//   // static bool _hasValidProfilePicture(SettingsProfileImageProvider provider) {
//   //   final picture =
//   //       provider.profileViewImageResponse.data?.userProfile?.profilePicture;
//   //   return picture != null && picture != 'null' && picture.isNotEmpty;
//   // }
// }

// class HeaderPainter extends CustomPainter {
//   final Gradient gradient;

//   HeaderPainter({required this.gradient});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..shader = gradient.createShader(
//         Rect.fromLTWH(0, 0, size.width, size.height),
//       );

//     final path = Path();
//     path.lineTo(0, size.height * 0.65);

//     //* Deep and smooth curve
//     path.quadraticBezierTo(
//       size.width / 2,
//       size.height + 50, // Control point is pushed down
//       size.width,
//       size.height * 0.65, // End point
//     );

//     path.lineTo(size.width, 0);
//     path.close();

//     canvas.drawPath(path, paint);
//   }

//   @override
//   bool shouldRepaint(covariant HeaderPainter oldDelegate) {
//     return oldDelegate.gradient != gradient;
//   }
// }
