import 'package:app_economia/models/inventory.dart';
import 'package:app_economia/models/user.dart';
import 'package:app_economia/providers/inventory_provider.dart';
import 'package:app_economia/providers/login_provider.dart';
import 'package:app_economia/providers/user_provider.dart';
import 'package:app_economia/screens/home/item/widget/item_inventory.dart';
import 'package:app_economia/screens/home/item/widget/segment_top.dart';
import 'package:app_economia/widgets/animated_button.dart';
import 'package:app_economia/widgets/bottom_decoration.dart';
import 'package:app_economia/widgets/top_decoration.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isScrolling = false;

  void _navigateBack() {
    context.read<LoginProvider>().logout();
    Navigator.pushNamed(context, "/login");
  }

  void _navigateShowInfoQR() {
    Navigator.pushNamed(context, "/item_inventory_qr_screen");
  }

  void _navigateCaptureQR() {
    Navigator.pushNamed(context, "/item_inventory_capture_qr_screen");
  }

  Widget _buildError(String error) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 50.h),
          Image(
            image: const AssetImage("assets/error.png"),
            width: 35.w,
            height: 35.h,
            color: const Color(0xFF777777),
          ),
          SizedBox(height: 2.h),
          Text(
            "Ha ocurrido un error al cargar\n$error",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFF777777),
              fontSize: 7.sp,
              height: 1.4,
              fontFamily: 'inter-regular',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyData() {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 50.h),
          Image(
            image: const AssetImage("assets/box.png"),
            width: 35.w,
            height: 35.w,
            color: const Color(0xFF777777),
          ),
          SizedBox(height: 2.h),
          Text(
            "No se encontraron datos\nde los bienes.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFF777777),
              fontSize: 7.sp,
              height: 1.4,
              fontFamily: 'inter-regular',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 50.h),
          SpinKitFadingFour(
            color: const Color(0xFF960E53),
            size: 30.w,
          ),
        ],
      ),
    );
  }

  Widget _buildTopButtons() {
    return Column(
      children: [
        SizedBox(height: 2.h),
        SizedBox(
          height: 30.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(width: 8.w),
              AnimatedButton(
                width: 33.w,
                height: 32.w,
                colorDarken: true,
                onPressed: () => _navigateShowInfoQR(),
                widget: Icon(
                  Icons.info_outline_rounded,
                  size: 15.sp,
                  color: Colors.white,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF960E53),
                  borderRadius: BorderRadius.circular(4.h),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 0,
                      offset: const Offset(-3, 6),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 10.w),
              AnimatedButton(
                height: 32.w,
                width: 33.w,
                colorDarken: true,
                onPressed: () => _navigateCaptureQR(),
                widget: Icon(
                  Icons.qr_code_rounded,
                  size: 15.sp,
                  color: Colors.white,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF960E53),
                  borderRadius: BorderRadius.circular(4.h),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 0,
                      offset: const Offset(-3, 6),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        SizedBox(height: 8.h),
        const SegmentTop(),
        Divider(
          color: const Color(0xFFDFDFDF),
          height: 15.h,
          thickness: 0.7.sp,
          indent: 0,
          endIndent: 0,
        ),
      ],
    );
  }

  Widget build(BuildContext context) {
    InventoryProvider inventory =
        Provider.of<InventoryProvider>(context, listen: true);
    User user = context.read<LoginProvider>().user!;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: const Color(0xFFF8F8F8),
        scrolledUnderElevation: 0,
      ),
      body: NotificationListener<ScrollNotification>(
        onNotification: (scrollNotification) {
          if (scrollNotification is ScrollStartNotification) {
            _isScrolling = true;
          } else if (scrollNotification is ScrollUpdateNotification) {
            _isScrolling = true;
          } else if (scrollNotification is ScrollEndNotification) {
            _isScrolling = false;
          }
          return true;
        },
        child: RefreshIndicator(
          color: const Color(0xFF960E53),
          backgroundColor: Colors.white,
          onRefresh: () async {
            inventory.update();
          },
          child: Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Column(
                        children: [
                          TopDecoration(
                            title: "Estas en los\nBienes de",
                            subtitle: "\n${user.name}",
                            onButtonTab: _navigateBack,
                          ),
                          SizedBox(height: 5.h),
                          _buildTopButtons(),
                        ],
                      ),
                    ),
                    FutureBuilder<List<Inventory>>(
                      future: inventory.fetchInventory(user.userId),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return SliverToBoxAdapter(
                              child: _buildProgressIndicator());
                        } else if (snapshot.hasError) {
                          return SliverToBoxAdapter(
                              child: _buildError(snapshot.error.toString()));
                        } else if (!snapshot.hasData ||
                            snapshot.data!.isEmpty) {
                          return SliverToBoxAdapter(child: _buildEmptyData());
                        }

                        return SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              return AnimationConfiguration.staggeredList(
                                position: index,
                                duration: Duration(
                                    milliseconds: _isScrolling ? 0 : 400),
                                child: SlideAnimation(
                                  verticalOffset: 20.0,
                                  child: FadeInAnimation(
                                    child: ItemInventory(
                                      inventory: snapshot.data![index],
                                    ),
                                  ),
                                ),
                              );
                            },
                            childCount: snapshot.data!.length,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const BottomDecoration(),
            ],
          ),
        ),
      ),
    );
  }
}


/*
 Expanded(
            child: FutureBuilder(
              future: inventory.fetchInventory(user.userId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return _buildProgressIndicator();
                } else if (snapshot.hasError) {
                  return _buildError(snapshot.error.toString());
                } else if (snapshot.data!.isEmpty) {
                  return _buildEmptyData();
                }

                return AnimationLimiter(
                  child: RefreshIndicator(
                    color: const Color(0xFF960E53),
                    backgroundColor: Colors.white,
                    onRefresh: () async {
                      inventory.update();
                    },
                    child: ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        return AnimationConfiguration.staggeredList(
                          position: index,
                          duration: const Duration(milliseconds: 400),
                          child: SlideAnimation(
                            verticalOffset: 1.0,
                            child: FadeInAnimation(
                              child: ItemInventory(
                                  inventory: snapshot.data![index]),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
          */