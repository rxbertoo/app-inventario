import 'package:app_economia/models/user.dart';
import 'package:app_economia/providers/login_provider.dart';
import 'package:app_economia/providers/user_provider.dart';
import 'package:app_economia/widgets/bottom_decoration.dart';
import 'package:app_economia/widgets/top_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';

class SearchWorkerScreen extends StatefulWidget {
  const SearchWorkerScreen({super.key});

  @override
  State<SearchWorkerScreen> createState() => _SearchWorkerScreenState();
}

class _SearchWorkerScreenState extends State<SearchWorkerScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<UserProvider>().loadUsers("");
  }

  void _navigateBack() {
    Navigator.pop(context);
  }

  Widget _buildError(String error) {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 50.h),
          Image(
            image: const AssetImage("assets/error.png"),
            width: 30.w,
            height: 30.h,
            color: const Color(0xFF777777),
          ),
          SizedBox(height: 5.h),
          Text(
            "Ha ocurrido un error al cargar\n$error",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFF777777),
              fontSize: 7.sp,
              height: 1.7,
              fontFamily: 'inter-regular',
            ),
          ),
        ],
      ),
    );
  }

  BorderRadiusGeometry _buildBorderUser(int index, AsyncSnapshot snapshot) {
    return index == 0 && index == snapshot.data!.length - 1
        ? BorderRadius.circular(6.h)
        : index == 0
            ? BorderRadius.only(
                topLeft: Radius.circular(6.h),
                topRight: Radius.circular(6.h),
              )
            : index == snapshot.data!.length - 1
                ? BorderRadius.only(
                    bottomLeft: Radius.circular(6.h),
                    bottomRight: Radius.circular(6.h),
                  )
                : BorderRadius.zero;
  }

  Widget _buildUser(User user, int index, AsyncSnapshot snapshot) {
    return Center(
      child: InkWell(
        onTap: () {
          LoginProvider loginProvider =
              Provider.of<LoginProvider>(context, listen: false);
          loginProvider.setUser(user);

          Navigator.pop(context);
        },
        child: Container(
          height: 22.w,
          width: 145.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: _buildBorderUser(index, snapshot),
            border: Border(
              bottom: BorderSide(
                color: Colors.black12,
                width: index == snapshot.data!.length - 1 ? 0.01 : 0.6.w,
              ),
            ),
          ),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 5.w),
                Icon(
                  Icons.person,
                  size: 11.sp,
                  color: const Color(0xFF777777),
                ),
                SizedBox(width: 3.w),
                SizedBox(
                  width: 115.w,
                  child: Text(
                    user.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(
                      color: const Color(0xFF777777),
                      fontSize: 8.sp,
                      fontFamily: 'inter-regular',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _deleteButton() {
    return IconButton(
      onPressed: () {
        _searchController.clear();
        setState(() {
          context.read<UserProvider>().loadUsers("");
        });
      },
      icon: Icon(
        Icons.close,
        size: 6.sp,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: const Color(0xFFF8F8F8),
        scrolledUnderElevation: 0,
      ),
      body: Column(
        children: [
          TopDecoration(
            title: "Lista de\nTrabajadores",
            subtitle: "\nDisponibles actualmente",
            onButtonTab: _navigateBack,
          ),
          SizedBox(height: 8.h),
          Container(
            height: 22.w,
            width: 145.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6.h),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 0,
                  offset: const Offset(-3, 6),
                ),
              ],
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 8),
                child: TextField(
                  autofocus: false,
                  controller: _searchController,
                  cursorColor: Colors.black,
                  cursorWidth: 1,
                  decoration: InputDecoration(
                    hintText: 'Buscar trabajador...',
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.black,
                      size: 10.w,
                    ),
                    border: const OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? _deleteButton()
                        : null,
                    hintStyle: TextStyle(
                      color: const Color(0xFF777777),
                      fontSize: 8.sp,
                      fontFamily: 'inter-regular',
                    ),
                  ),
                  style: TextStyle(
                    color: const Color(0xFF777777),
                    fontSize: 8.sp,
                    fontFamily: 'inter-regular',
                  ),
                  onChanged: (value) {
                    setState(() {
                      UserProvider userProvider =
                          Provider.of<UserProvider>(context, listen: false);
                      userProvider.loadUsers(value);
                    });
                  },
                ),
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: FutureBuilder(
              future: context.read<UserProvider>().users,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return AnimationLimiter(
                    child: ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final User user = snapshot.data![index];
                        return AnimationConfiguration.staggeredList(
                          position: index,
                          duration: const Duration(milliseconds: 400),
                          child: SlideAnimation(
                            verticalOffset: 20.0,
                            child: FadeInAnimation(
                              child: _buildUser(user, index, snapshot),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                } else if (snapshot.hasError) {
                  return _buildError(snapshot.error.toString());
                }
                return Center(
                  child: SpinKitFadingFour(
                    color: const Color(0xFF960E53),
                    size: 30.w,
                  ),
                );
              },
            ),
          ),
          const BottomDecoration(),
        ],
      ),
    );
  }
}
