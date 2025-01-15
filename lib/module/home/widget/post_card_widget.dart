import 'package:flutter/material.dart';
import 'package:flutter_sizer/flutter_sizer.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';

import '../../../helper/check_internet_connection.dart';
import '../../../helper/snackbar_helper.dart';
import '../../../model/post_list_model.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/assets.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/icon_widget.dart';
import '../../../widgets/image _view_widget.dart';
import '../../../widgets/network_cache_image_widget.dart';
import '../../../widgets/post_coursel.dart';
import '../../../widgets/read_more_widget.dart';
import '../home_screen.dart';
import 'action_icon_post_widget.dart';

class PostCard extends StatelessWidget {
  final PostListData post;
  final RxBool isLiked;
  final RxInt likesCount;
  final Function(int) onLike;
  final Function(int) onDislike;
  final Function(int) onComments;
  final Function(int) onShares;
  final Function(int) onLikesList;

  const PostCard({
    Key? key,
    required this.post,
    required this.isLiked,
    required this.likesCount,
    required this.onLike,
    required this.onDislike,
    required this.onComments,
    required this.onShares,
    required this.onLikesList,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.all(8),
      width: MediaQuery.of(context).size.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          const SizedBox(height: 5),
          if (post.caption != null)
            ReadMoreText(
              post.caption!,
              trimMode: TrimMode.Line,
              trimLines: 2,
              colorClickableText: Colors.pink,
              trimCollapsedText: 'Show more',
              trimExpandedText: 'Show less',
              moreStyle: TextStyle(
                  fontSize: 14.dp,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey),
            ),

          // ReadMoreText(
          //   text: post.caption!,
          //   maxLines: 3,
          //   fontWeight: FontWeight.w400,
          //   fontSize: 14.dp,
          //   color: Colors.grey,
          // ),
          const SizedBox(height: 5),
          (post.mediaType == 1 || (post.media?.isEmpty ?? true))
              ? Container()
              : ProductDetailCoursel<String>(
                  items: post.media ?? [],
                  itemBuilder: (context, image, index) {
                    return ImageView(
                      size: size,
                      image: image,
                    );
                  },
                ),

          // squareNetworkCacheImgWidget(
          //   imageUrl: post.media ?? '',
          //   height: 290.dp,
          //   width: MediaQuery.of(context).size.width,
          // ),
          const SizedBox(height: 8),
          _buildActions(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: [
            roundNetworkCacheImgWidget(
              imageUrl: post.postUserProfileImage ?? '',
              height: 29.dp,
              width: 29.dp,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 15),
            AppText(
              text: post.postUserName ?? '',
              fontWeight: FontWeight.w700,
              fontSize: 16.dp,
              color: AppColors.black,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        IconWidget(
          image: IconsAsset.moreHorizontal,
          height: 16.dp,
        ),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
    return Row(
      children: [
        Obx(
          () => ActionIconInPost(
            icon: isLiked.value ? IconsAsset.favorite : IconsAsset.favoriteIcon,
            total: '${likesCount.value}',
            onTapIcon: () async {
              if (!await CheckInternetConnection().internetAvailable()) {
                AppSnackBar.noInterNetSnackBar();
                return;
              }
              if (isLiked.value) {
                isLiked.value = false;
                likesCount.value--;
                post.isLikesByAuthUser = 0;
                onDislike(post.id ?? 0);
              } else {
                isLiked.value = true;
                likesCount.value++;
                post.isLikesByAuthUser = 1;
                onLike(post.id ?? 0);
              }
            },
            onTapTotal: () => onLikesList(post.id ?? 0),
          ),
        ),
        const SizedBox(width: 13),
        ActionIconInPost(
          icon: IconsAsset.comments,
          total: '${post.comments ?? ''}',
          onTapIcon: () => onComments(post.id ?? 0),
          onTapTotal: () => onComments(post.id ?? 0),
        ),
        const SizedBox(width: 13),
        ActionIconInPost(
          icon: IconsAsset.share,
          total: '${post.shares ?? ''}',
          onTapIcon: () => onShares(post.id ?? 0),
          onTapTotal: () => onShares(post.id ?? 0),
        ),
      ],
    );
  }
}
