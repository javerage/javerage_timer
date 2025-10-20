import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:javerage_timer/features/timer/application/timer_bloc.dart';
import 'package:numberpicker/numberpicker.dart';

/// The `ActionsButtons` class in Dart is a stateless widget that displays different action buttons
/// based on the state of a `TimerBloc` in a Flutter application.
class ActionsButtons extends StatelessWidget {
  const ActionsButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerBloc, TimerState>(
      buildWhen: (prev, state) => prev.runtimeType != state.runtimeType,
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ...switch (state) {
              TimerInitial() => [
                  FloatingActionButton(
                    child: const Icon(Icons.timer_outlined),
                    onPressed: () async {
                      final duration = await _showDurationPicker(context);
                      if (duration != null && context.mounted) {
                        context.read<TimerBloc>().add(
                              TimerStarted(
                                duration: duration.inSeconds,
                              ),
                            );
                      }
                    },
                  ),
                ],
              TimerTicking() => [
                  FloatingActionButton(
                    child: const Icon(Icons.pause),
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerPause()),
                  ),
                  FloatingActionButton(
                    child: const Icon(Icons.flag),
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerLapPressed()),
                  ),
                  FloatingActionButton(
                    child: const Icon(Icons.replay),
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerReset()),
                  ),
                ],
              TimerPaused() => [
                  FloatingActionButton(
                    child: const Icon(Icons.play_arrow),
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerResumed()),
                  ),
                  FloatingActionButton(
                    child: const Icon(Icons.replay),
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerReset()),
                  ),
                ],
              TimerFinished() => [
                  FloatingActionButton(
                    child: const Icon(Icons.replay),
                    onPressed: () =>
                        context.read<TimerBloc>().add(const TimerReset()),
                  ),
                ],
            },
          ],
        );
      },
    );
  }

  Future<Duration?> _showDurationPicker(BuildContext context) async {
    int hours = 0;
    int minutes = 0;
    int seconds = 0;

    return showModalBottomSheet<Duration>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return SizedBox(
              height: 300,
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Semantics(
                          label: 'Hours',
                          child: NumberPicker(
                            value: hours,
                            minValue: 0,
                            maxValue: 23,
                            onChanged: (value) => setState(() => hours = value),
                            haptics: true,
                          ),
                        ),
                        const Text("h"),
                        Semantics(
                          label: 'Minutes',
                          child: NumberPicker(
                            value: minutes,
                            minValue: 0,
                            maxValue: 59,
                            onChanged: (value) =>
                                setState(() => minutes = value),
                            haptics: true,
                          ),
                        ),
                        const Text("m"),
                        Semantics(
                          label: 'Seconds',
                          child: NumberPicker(
                            value: seconds,
                            minValue: 0,
                            maxValue: 59,
                            onChanged: (value) =>
                                setState(() => seconds = value),
                            haptics: true,
                          ),
                        ),
                        const Text("s"),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      final duration = Duration(
                          hours: hours, minutes: minutes, seconds: seconds);
                      Navigator.of(context).pop(duration);
                    },
                    child: const Text('Start'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}