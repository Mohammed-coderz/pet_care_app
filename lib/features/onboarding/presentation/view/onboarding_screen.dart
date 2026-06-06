import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pet_care/core/utils/responsive.dart';

import '../../../../core/constant/png_const.dart';
import '../../../auth/presentation/login/view/login_screen.dart';
import '../../data/model/onboarding_model.dart';
import '../widgets/onboarding_button.dart';
import '../widgets/onboarding_indicator.dart';
import '../widgets/onboarding_page_item.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;

  int _currentIndex = 0;

  final List<OnboardingModel> _items = const [
    OnboardingModel(
      image: PngConst.onboarding1,
      title: 'Manage your pets in\none place.',
      description:
      'Keep track of their health,\nappointments, and daily\nmoments with ease.',
    ),
    OnboardingModel(
      image: PngConst.onboarding2,
      title: 'Never miss a beat',
      description:
      'Track vaccinations, schedule\nappointments, and set custom\nreminders for your pet’s daily routine.',
    ),
    OnboardingModel(
      image: PngConst.onboarding3,
      title: 'Trusted Care\nNear You',
      description:
      'Find the best veterinary clinics,\ngroomers, and pet sitters in your area\ninstantly.',
    ),
  ];

  bool get _isLastPage => _currentIndex == _items.length - 1;

  @override
  void initState() {
    super.initState();

    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();

    super.dispose();
  }

  Future<void> _nextPage() async {
    if (_isLastPage) {
      _goNext();
      return;
    }

    await _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _skip() {
    _goNext();
  }

  void _goNext() {

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );

    debugPrint('Go to Login Screen');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _items.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingPageItem(
                    item: _items[index],
                  );
                },
              ),
            ),

            OnboardingIndicator(
              currentIndex: _currentIndex,
              length: _items.length,
            ),

            SizedBox(height: responsiveHeight(context, 40)),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: OnboardingButton(
                text: _isLastPage ? 'Get Started' : 'Next',
                onPressed: _nextPage,
              ),
            ),

            SizedBox(height: responsiveHeight(context, 22)),

            if (!_isLastPage)
              TextButton(
                onPressed: _skip,
                child: Text(
                  'Skip',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              )
            else
              const SizedBox(height: 48),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}