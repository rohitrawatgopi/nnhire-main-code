import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:nn_hire_main/utils/app_text.dart';

class CustomDrawer extends StatelessWidget {
  final Function(String) onItemSelected;
  final VoidCallback onLogout;

  const CustomDrawer({
    super.key,
    required this.onItemSelected,
    required this.onLogout,
  });

  Widget _drawerItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54, weight: 1),
      title: Text(title, style: const TextStyle(fontSize: 16)),
      onTap: () {
        onTap();
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  SizedBox(
                    width: 48.w,
                    height: 48.h,
                    child: ClipOval(
                      child: SvgPicture.asset(
                        "assets/images/file.svg",
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                  ),
                  Gap(8.w),
                  AppText(
                    title: "NN",
                    fontSize: 28.sp,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                  AppText(
                    title: "Hire",
                    fontSize: 28.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: const Icon(Icons.close, size: 28),
                  ),
                ],
              ),
            ),
            _drawerItem(context, Icons.dashboard_outlined, "Dashboard", () {
              onItemSelected("dashboard");
            }),
            _drawerItem(context, Icons.search, "Find Jobs", () {
              onItemSelected("find_jobs");
            }),
            _drawerItem(
              context,
              Icons.description_outlined,
              "My Application",
              () {
                onItemSelected("my_applications");
              },
            ),
            _drawerItem(
              context,
              Icons.favorite_border_outlined,
              "Saved Jobs",
              () {
                onItemSelected("saved_jobs");
              },
            ),
            _drawerItem(
              context,
              Icons.notifications_none_outlined,
              "Notification",
              () {
                onItemSelected("notifications");
              },
            ),
            _drawerItem(context, Icons.handshake_outlined, "Help Center", () {
              onItemSelected("help_center");
            }),
            const Spacer(),
            const Divider(),
            _drawerItem(context, Icons.settings_outlined, "Setting", () {
              debugPrint("⚙️ Settings Clicked");
              onItemSelected("setting");
            }),
            _drawerItem(context, Icons.logout_outlined, "Logout", onLogout),
          ],
        ),
      ),
    );
  }
}
