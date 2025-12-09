import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class BigContainer extends StatelessWidget {
  final String? title;
  final Color? color;
  final IconData? icon;
  final String? link;
  const BigContainer({
    required this.link,
    required this.title,
    required this.color,
    required this.icon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (link != null) {
          Get.toNamed(link.toString());
        }
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: color,
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              offset: const Offset(3, 3),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              title.toString(),
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 10),
            Icon(icon, color: Colors.white, size: 60),
          ],
        ),
      ),
    );
  }
}
