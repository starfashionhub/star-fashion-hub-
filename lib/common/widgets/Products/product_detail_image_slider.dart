import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:try001/common/widgets/Products/FullScreenImageViewer.dart';
import 'package:try001/features/authentication/controllers/wishlist_controller.dart';

import '../../../features/authentication/screen/curved_edges_widget.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../appbarforhomescreen.dart';
import '../images/t_round_image.dart';

class TProductImageSlider extends StatelessWidget {
  final List<String> images;
  final int id;

  const TProductImageSlider({
    super.key,
    required this.images,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final wishlistController = Get.find<WishlistController>();

    return TCurvedEdgesWidget(
      child: Container(
        color: Theme.of(context).brightness == Brightness.dark
            ? Tcolors.darkgrey
            : Tcolors.light,
        child: Stack(
          children: [
            /// Main Product Image
            SizedBox(
              height: 400,
              child: Padding(
                padding: EdgeInsets.all(Tsize.productImageRadius * 2),
                child: Center(
                  child: Image.network(
                    images.isNotEmpty ? images[0] : '',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image),
                    loadingBuilder: (context, child, loadingProgress) =>
                    loadingProgress == null
                        ? child
                        : const CircularProgressIndicator(),
                  ),
                ),
              ),
            ),

            /// Image Slider Thumbnails
            Positioned(
              right: 0,
              bottom: 30,
              left: Tsize.defaultSpace,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (_, __) =>
                  const SizedBox(width: Tsize.spaceBtwItems),
                  itemCount: images.length,
                  itemBuilder: (_, index) => GestureDetector(
                    onTap: () {
                      /// Open Fullscreen Image Viewer
                      Get.to(() => FullScreenImageViewer(
                        images: images,
                        initialIndex: index,
                      ));
                    },
                    child: TRoundedImage(
                      imageUrl: images[index],
                      width: 80,
                      backgroundColor:
                      Theme.of(context).brightness == Brightness.dark
                          ? Tcolors.darkgrey
                          : Tcolors.light,
                      border: Border.all(color: Tcolors.primarycolor),
                      padding: const EdgeInsets.all(Tsize.sm),
                    ),
                  ),
                ),
              ),
            ),

            /// App Bar with Heart Icon
            Sfhappbar(
              showBackArrow: true,
              actions: [
                Obx(() {
                  final isWishlisted = wishlistController.isInWishlist(id);

                  return IconButton(
                    icon: Icon(
                      isWishlisted
                          ? CupertinoIcons.heart_fill
                          : CupertinoIcons.heart,
                      color: isWishlisted ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      wishlistController.toggleWishlist(id);
                    },
                  );
                })
              ],
            )
          ],
        ),
      ),
    );
  }
}
