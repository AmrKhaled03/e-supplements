import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class SmallContainer extends StatelessWidget {
  final String? link;
  final String? title;
  final String? ref;

  const SmallContainer({
    required this.link,
    required this.title,
    required this.ref,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (ref != null) {
          Get.toNamed(ref.toString());
        }
      },
      child: Container(
        height: 150,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black,
              offset: const Offset(3, 3),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
          borderRadius: BorderRadius.circular(30),
          color: Colors.black,
        ),
        child: Stack(
          alignment: AlignmentGeometry.center,
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(25),
                child: Image.asset(link.toString(), fit: BoxFit.cover),
              ),
            ),

            Container(
              width: MediaQuery.of(context).size.width,
              height: 50,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 244, 232, 232),
              ),
              child: Center(
                child: Text(
                  title.toString(),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        offset: Offset(1, 1),
                        blurRadius: 5,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
