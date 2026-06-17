import 'package:flutter/material.dart';

class CameraPage extends StatelessWidget {
  const CameraPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.black87,
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),

                  const Icon(Icons.flash_on, color: Colors.white, size: 28),
                ],
              ),
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,

            child: Padding(
              padding: const EdgeInsets.only(bottom: 30, left: 25, right: 25),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                crossAxisAlignment: CrossAxisAlignment.center,

                children: [
                  Container(
                    width: 55,
                    height: 55,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),

                      image: const DecorationImage(
                        image: NetworkImage(
                          "https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d",
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Container(
                    width: 85,
                    height: 85,

                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 6),
                    ),

                    child: Center(
                      child: Container(
                        width: 68,
                        height: 68,

                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),

                  const Icon(Icons.cameraswitch, color: Colors.white, size: 35),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
