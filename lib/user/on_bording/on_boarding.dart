import 'package:flutter/material.dart';
import 'package:groccery_app/user/authentication/sign_in_page.dart';
import 'package:groccery_app/user/utils/app_color.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({super.key, this.onFinish});
  final VoidCallback? onFinish;

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {

  final PageController _controller = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentPage < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      widget.onFinish?.call();
    }
  }

  Widget buildDot(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: currentPage == index ? 20 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: currentPage == index
            ? AppColor.mainContainerColor
            : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: MediaQuery.sizeOf(context).height * 0.55,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: PageView(
              controller: _controller,
              onPageChanged: (value) {
                setState(() {
                  currentPage = value;
                });
              },
              children: const [
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Image(
                    image: AssetImage('assets/car.png'),
                    fit: BoxFit.contain,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Image(
                    image: AssetImage('assets/veg.png'),
                    fit: BoxFit.contain,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Image(
                    image: AssetImage('assets/straw.png'),
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) => buildDot(index)),
          ),
      
          const SizedBox(height: 30),
      
          Text(
            'Welcome to Groccery Shop',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColor.mainContainerColor,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
      
          const SizedBox(height: 20),
      
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Text(
              'Embrace on a cultural journey with fresh ingredients brought right to your kitchen. Explore a world of flavours and culinary delights with us.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColor.backgroundTextfieldColor,
                fontSize: 16,
                height: 1.4,
              ),
            ),
          ),
      
          const Spacer(),
      
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: nextPage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.mainContainerColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  currentPage == 2 ? 'Get Started' : 'Continue',
                  style: const TextStyle(
                    color: AppColor.mainTextColor,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
      
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
