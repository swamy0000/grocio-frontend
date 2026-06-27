import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_radius.dart';
import '../../../../../core/theme/app_text_styles.dart';

class HomeSearchBar extends StatefulWidget {
  const HomeSearchBar({
    super.key,
    this.onTap,
    this.onVoiceTap,
  });

  final VoidCallback? onTap;
  final VoidCallback? onVoiceTap;

  @override
  State<HomeSearchBar> createState() =>
      _HomeSearchBarState();
}

class _HomeSearchBarState
    extends State<HomeSearchBar> {
  static const _duration =
      Duration(milliseconds: 350);

  final List<String> _hints = const [
    'Search "Milk"',
    'Search "Eggs"',
    'Search "Rice"',
    'Search "Ice Cream"',
    'Search "Apple"',
    'Search "Bread"',
    'Search "Maggi"',
    'Search "Tomato"',
  ];

  late final Timer _timer;

  int _index = 0;

  @override
  void initState() {
    super.initState();

    _timer = Timer.periodic(
      const Duration(seconds: 3),
      (_) {
        if (!mounted) return;

        setState(() {
          _index =
              (_index + 1) % _hints.length;
        });
      },
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius:
          BorderRadius.circular(AppRadius.xl),
      child: InkWell(
        borderRadius:
            BorderRadius.circular(AppRadius.xl),
        onTap: widget.onTap,
        child: Ink(
          height: 58,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(
              AppRadius.xl,
            ),
            border: Border.all(
              color: Colors.grey.shade200,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(
                  .035,
                ),
                blurRadius: 20,
                offset: const Offset(
                  0,
                  8,
                ),
              ),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 18),

              Icon(
                Icons.search_rounded,
                size: 22,
                color: Colors.grey.shade700,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: AnimatedSwitcher(
                  duration: _duration,
                  transitionBuilder:
                      (
                        child,
                        animation,
                      ) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<
                            Offset>(
                          begin:
                              const Offset(
                            0,
                            .25,
                          ),
                          end:
                              Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent:
                                animation,
                            curve: Curves
                                .easeOut,
                          ),
                        ),
                        child: child,
                      ),
                    );
                  },
                  child: Text(
                    _hints[_index],
                    key: ValueKey(_index),
                    style:
                        AppTextStyles
                            .bodyMedium
                            .copyWith(
                      color:
                          AppColors
                              .textHint,
                    ),
                  ),
                ),
              ),

              Material(
                color:
                    Colors.grey.shade100,
                shape:
                    const CircleBorder(),
                child: InkWell(
                  customBorder:
                      const CircleBorder(),
                  onTap:
                      widget.onVoiceTap,
                  child: const Padding(
                    padding:
                        EdgeInsets.all(
                      10,
                    ),
                    child: Icon(
                      Icons
                          .mic_none_rounded,
                      size: 20,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }
}