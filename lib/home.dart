import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gsg_flutter/widgets/freelancer_widget.dart';

class Home extends StatelessWidget {
  Home({super.key});
  final List<String> imagesPaths = <String>[
    'assets/freelancer-1.png',
    'assets/freelancer-2.png',
    'assets/freelancer-3.png',
    'assets/freelancer-4.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        title: Image.asset('assets/logo.png'),
        actions: [
          Image.asset('assets/bell.png'),
          SizedBox(width: 20),
          Image.asset('assets/cart.png'),
          SizedBox(width: 20),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Color(0xffB2BACD),
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/search.svg',
                                color: Color(0xff232939),
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Search here',
                                style: TextStyle(
                                  color: Color(0xff232939),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Color(0xffB2BACD),
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: SvgPicture.asset('assets/sort.svg'),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: <Color>[Colors.white, Color(0xffCBDAEE)],
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Todays Deal",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            foreground:
                                Paint()
                                  ..style = PaintingStyle.stroke
                                  ..strokeWidth = 1
                                  ..color = Colors.black,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          '50% OFF',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          width: 217,
                          child: Text(
                            'Et provident eos est dolore. Eum libero eligendi molestias aut et quibusdam aspernatur.',
                            style: TextStyle(
                              color: Color(0xff5C6F81),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          color: Colors.black,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'BUY IT NOW',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Icon(Icons.arrow_forward, color: Colors.white),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Image.asset('assets/women.png', scale: .93),
                ],
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.only(left: 16, top: 5, bottom: 5),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: <Color>[Color(0xffC2D7F2), Colors.white],
                      stops: <double>[0.2, 0.7],
                    ),
                  ),
                  child: Text(
                    'Top Rated Freelances',
                    style: TextStyle(
                      color: Color(0xff1D1F24),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Text(
                    'View All',
                    style: TextStyle(
                      color: Color(0xff154883),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  FreelancerWidget(imagePath: imagesPaths[0]),
                  FreelancerWidget(imagePath: imagesPaths[1]),
                  FreelancerWidget(imagePath: imagesPaths[2]),
                  FreelancerWidget(imagePath: imagesPaths[3]),
                ],
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.only(left: 16, top: 5, bottom: 5),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: <Color>[Color(0xffC2D7F2), Colors.white],
                      stops: <double>[0.2, 0.7],
                    ),
                  ),
                  child: Text(
                    'Top Services',
                    style: TextStyle(
                      color: Color(0xff1D1F24),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Text(
                    'View All',
                    style: TextStyle(
                      color: Color(0xff154883),
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
            
          ],
        ),
      ),
    );
  }
}
