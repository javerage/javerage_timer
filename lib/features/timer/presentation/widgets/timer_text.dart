import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:javerage_timer/features/timer/application/timer_bloc.dart';

/// The TimerText class is a StatelessWidget in Dart that displays a timer in minutes and seconds
/// format.
class TimerText extends StatelessWidget {
  const TimerText({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TimerBloc>().state;
    final duration = state.duration;

    // Determine the initial duration from the state
    final int initialDuration = switch (state) {
      TimerInitial(duration: final d) => d,
      TimerTicking(initialDuration: final id) => id,
      TimerPaused(initialDuration: final id) => id,
      _ => 0,
    };

    // Decide the format based on the initial duration
    final bool showHours = initialDuration >= 3600;

    final hoursStr = (duration ~/ 3600).toString().padLeft(2, '0');
    final minutesStr = ((duration % 3600) ~/ 60).toString().padLeft(2, '0');
    final secondsStr = (duration % 60).toString().padLeft(2, '0');

    final timeStr = showHours
        ? '$hoursStr:$minutesStr:$secondsStr'
        : '$minutesStr:$secondsStr';

    return Text(
      timeStr,
      style: Theme.of(context).textTheme.displayMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w300,
            shadows: [
              Shadow(
                color: Colors.black.withAlpha(51),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
    );
  }
}