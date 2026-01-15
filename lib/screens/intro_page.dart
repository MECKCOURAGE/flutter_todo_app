import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  PageController controller = PageController();
  bool onLastPage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller,
            onPageChanged: (index) {
              setState(() {
                onLastPage = (index == 2);
                // print("$index, $onLastPage");
              });
            },
            children: [
              Container(
                color: Color.fromRGBO(253, 250, 111, 1.0),
                child: Image.asset('assets/images/Todo.png'),
              ),
              Container(
                color: Color.fromRGBO(220, 202, 182, 1.0),
                child: Image.asset('assets/images/Todolist.jpg'),
              ),
              Container(
                color: Color.fromRGBO(19, 175, 190, 1.0),
                child: Image.asset('assets/images/check.jpg'),
              ),
            ],
          ),

          Container(
            alignment: Alignment(0, 0.85),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, 'tasks');
                  },
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      color: Colors.teal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SmoothPageIndicator(
                  controller: controller,
                  count: 3,
                  effect: SwapEffect(
                    dotColor: Colors.teal,
                    activeDotColor: Colors.white,
                    type: SwapType.yRotation,
                  ),
                ),
                onLastPage
                    ? GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, 'tasks');
                        },
                        child: Text(
                          'Done',
                          style: TextStyle(
                            color: Colors.teal,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : GestureDetector(
                        onTap: () {
                          controller.nextPage(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.easeIn,
                          );
                        },
                        child: Icon(
                          Icons.arrow_forward,
                          color: Colors.teal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
