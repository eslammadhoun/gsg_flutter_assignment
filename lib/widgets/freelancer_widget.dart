import 'package:flutter/material.dart';

class FreelancerWidget extends StatelessWidget {
  const FreelancerWidget({super.key, required this.imagePath});
  final String imagePath;
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      height: 150,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          SizedBox(
            width: 75,
            height: 75,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(50),
              child: Image.asset(imagePath, fit: BoxFit.fitHeight),
            ),
          ),
          Positioned(
            top: 55,
            child: Container(
              padding: EdgeInsets.all(5),
              width: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Color(0xffE7EFFC),
                    spreadRadius: 0,
                    blurRadius: 16,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Wade Warren',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(150, 29, 31, 31),
                    ),
                  ),
                  Text(
                    'Beautician',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color.fromARGB(255, 29, 31, 36),
                    ),
                  ),
                  SizedBox(height: 5),
                  Container(
                    width: 60,
                    padding: EdgeInsets.symmetric(vertical: 2, horizontal: 5),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(130, 123, 235, 0.08),
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.star, color: Color(0xff827BEB), size: 18),
                          SizedBox(width: 4),
                          Text(
                            '4.9',
                            style: TextStyle(
                              color: Color(0xff1D1F24),
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
