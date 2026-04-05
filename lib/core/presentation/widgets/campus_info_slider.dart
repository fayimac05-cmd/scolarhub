import 'package:flutter/material.dart';
import 'package:scolarhub/core/theme/app_colors.dart';

class CampusInfoSlider extends StatefulWidget {
  const CampusInfoSlider({super.key});

  @override
  State<CampusInfoSlider> createState() => _CampusInfoSliderState();
}

class _CampusInfoSliderState extends State<CampusInfoSlider> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _slides = [
    {
      'title': 'Bienvenue sur le Campus',
      'subtitle': 'Découvrez les nouvelles installations de la bibliothèque.',
      'color': AppColors.primary,
    },
    {
      'title': 'Événement Sportif',
      'subtitle': 'Tournoi de football inter-classes ce weekend.',
      'color': AppColors.secondary,
    },
    {
      'title': 'Rappel Inscriptions',
      'subtitle': 'Dernier délai pour valider votre semestre le 15!',
      'color': AppColors.textPrimary,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemCount: _slides.length,
            itemBuilder: (context, index) {
              final slide = _slides[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: slide['color'],
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      slide['title'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      slide['subtitle'],
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _slides.length,
            (index) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: _currentPage == index ? 24 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: _currentPage == index ? AppColors.primary : AppColors.stroke,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
