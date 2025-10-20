import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:javerage_timer/features/timer/application/timer_bloc.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/actions_buttons.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/background.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/timer_progress_indicator.dart';
import 'package:javerage_timer/features/timer/presentation/widgets/timer_text.dart';

/// The TimerView class in Dart defines a widget for displaying a timer with associated actions in a
/// responsive layout.
class TimerView extends StatelessWidget {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Timer')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isPortrait = constraints.maxHeight > constraints.maxWidth;
          final verticalPadding = isPortrait
              ? constraints.maxHeight * 0.1
              : constraints.maxHeight * 0.05;
          return Stack(
            children: [
              const Background(),
              _TimerView(
                verticalPadding: verticalPadding,
                viewPortHeight: constraints.maxHeight,
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The _TimerView class is a StatelessWidget in Dart that displays a TimerText widget with specified
/// vertical padding and ActionButtons below it.
class _TimerView extends StatelessWidget {
  const _TimerView({
    required this.verticalPadding,
    required this.viewPortHeight,
  });

  final double verticalPadding;
  final double viewPortHeight;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: viewPortHeight),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.symmetric(vertical: verticalPadding),
              child: Center(
                child: BlocBuilder<TimerBloc, TimerState>(
                  builder: (context, state) {
                    final double progress = switch (state) {
                      TimerInitial() => 1.0,
                      TimerTicking(
                        duration: final d,
                        initialDuration: final id,
                      ) =>
                        d / id,
                      TimerPaused(
                        duration: final d,
                        initialDuration: final id,
                      ) =>
                        d / id,
                      TimerFinished() => 0.0,
                    };
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        TimerProgressIndicator(progress: progress),
                        const TimerText(),
                      ],
                    );
                  },
                ),
              ),
            ),
            const ActionsButtons(),
            BlocBuilder<TimerBloc, TimerState>(
              builder: (context, state) {
                final laps = switch (state) {
                  TimerTicking(laps: final l) => l,
                  TimerPaused(laps: final l) => l,
                  _ => <int>[],
                };
                if (laps.isEmpty) {
                  return const SizedBox.shrink();
                }
                return LapListView(laps: laps);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class LapListView extends StatelessWidget {
  const LapListView({super.key, required this.laps});

  final List<int> laps;

  String _formatDuration(int seconds) {
    final minutes = (seconds / 60).floor().toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: laps.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: Text(
            'Lap ${index + 1}',
            style: const TextStyle(color: Colors.white),
          ),
          trailing: Text(
            _formatDuration(laps[index]),
            style: const TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }
}