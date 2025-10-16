import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flyingdarkdev/common/widget/custom_divider.dart';
import 'package:flyingdarkdev/common/widget/loader_widget.dart';
import 'package:flyingdarkdev/common/widget/my_refresh_indicator.dart';
import 'package:flyingdarkdev/common/widget/no_data_widget.dart';
import 'package:flyingdarkdev/common/widget/post_list.dart';
import 'package:flyingdarkdev/languages/languages_keys.dart';
import 'package:flyingdarkdev/model/post_story/post_model.dart';
import 'package:flyingdarkdev/model/user_model/user_model.dart';
import 'package:flyingdarkdev/screen/camera_screen/camera_screen.dart';
import 'package:flyingdarkdev/screen/create_feed_screen/create_feed_screen.dart';
import 'package:flyingdarkdev/screen/feed_screen/feed_screen_controller.dart';
import 'package:flyingdarkdev/screen/feed_screen/widget/feed_top_view.dart';
import 'package:flyingdarkdev/screen/feed_screen/widget/story_view.dart';
import 'package:flyingdarkdev/screen/live_stream/create_live_stream_screen/create_live_stream_screen.dart';
import 'package:flyingdarkdev/screen/profile_screen/widget/post_options_sheet.dart';
import 'package:flyingdarkdev/utilities/text_style_custom.dart';
import 'package:flyingdarkdev/utilities/theme_res.dart';

class FeedScreen extends StatelessWidget {
  final User? myUser;

  const FeedScreen({super.key, this.myUser});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FeedScreenController(myUser.obs));
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FeedTopView(controller: controller),
          Expanded(
              child: MyRefreshIndicator(
            refreshKey: controller.refreshKey,
            onRefresh: controller.onRefresh,
            shouldRefresh: true,
            child: Stack(
              children: [
                Obx(() {
                  if (!controller.isLoading.value && controller.posts.isEmpty) {
                    return Stack(
                      children: [
                        NoDataView(
                            safeAreaTop: false,
                            title: LKey.noUserPostsTitle.tr,
                            description: LKey.noUserPostsDescription.tr),
                        SingleChildScrollView(
                          child: SizedBox(
                              width: double.infinity, height: Get.height),
                        ),
                      ],
                    );
                  }
                  if (controller.isLoading.value && controller.posts.isEmpty) {
                    return const LoaderWidget();
                  }
                  return const SizedBox();
                }),
                SingleChildScrollView(
                  controller: controller.postScrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      StoryView(controller: controller),
                      PostList(
                          posts: controller.posts,
                          isLoading: false.obs,
                          shrinkWrap: true,
                          showNoData: false)
                    ],
                  ),
                ),
              ],
            ),
          ))
        ],
      ),
      floatingActionButton: _buildPublishFAB(context, controller),
    );
  }

  Widget _buildPublishFAB(BuildContext context, FeedScreenController controller) {
    return FloatingActionButton(
      onPressed: () {
        Get.bottomSheet(
          PublishSheet(controller: controller),
          isScrollControlled: true,
          barrierColor: Colors.black.withValues(alpha: 0.7),
        );
      },
      backgroundColor: const Color(0xFF7C3AED),
      shape: const CircleBorder(),
      child: const Icon(Icons.add, color: Colors.white, size: 28),
    );
  }
}

class PublishSheet extends StatelessWidget {
  final FeedScreenController controller;

  const PublishSheet({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    List<PublishType> postOptions = PublishType.values;
    return Container(
      decoration: const ShapeDecoration(
          color: Colors.white,
          shape: SmoothRectangleBorder(
            borderRadius: SmoothBorderRadius.vertical(
                top: SmoothRadius(cornerRadius: 30, cornerSmoothing: 1)),
          )),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CustomDivider(
                margin: EdgeInsets.symmetric(vertical: 10), width: 120),
            Column(
              children: List.generate(
                postOptions.length,
                (index) {
                  PublishType data = postOptions[index];
                  return PublishOptionItem(
                      onTap: () {
                        Get.back();
                        switch (data) {
                          case PublishType.feed:
                            Get.to(() => CreateFeedScreen(
                                createType: CreateFeedType.feed,
                                onAddPost: ({Post? post, CreateFeedType? type}) {
                                  controller.onAddPost(post);
                                }));
                          case PublishType.story:
                            Get.to(() => const CameraScreen(cameraType: CameraScreenType.story));
                          case PublishType.reels:
                            Get.to(() => const CameraScreen(
                                cameraType: CameraScreenType.post));
                          case PublishType.goLive:
                            Get.to(() => const CreateLiveStreamScreen());
                        }
                      },
                      image: data.image,
                      text: data.title);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PublishOptionItem extends StatelessWidget {
  final String image;
  final String text;
  final VoidCallback onTap;

  const PublishOptionItem(
      {super.key,
      required this.image,
      required this.text,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
              child: Row(
                children: [
                  Image.asset(image,
                      color: textDarkGrey(context), height: 35, width: 35),
                  const SizedBox(width: 20),
                  Expanded(
                      child: Text(
                    text,
                    style: TextStyleCustom.unboundedRegular400(
                        fontSize: 15, color: textDarkGrey(context)),
                  ))
                ],
              ),
            ),
          ),
          const CustomDivider()
        ],
      ),
    );
  }
}
