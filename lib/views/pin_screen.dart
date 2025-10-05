import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/pin_bloc.dart';
import '../blocs/pin_event.dart';
import '../blocs/pin_state.dart';
import 'home_screen.dart';

class PinScreen extends StatefulWidget {
  const PinScreen({super.key});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _offsetAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    // Shake animation sequence: → ← → ← → back to center
    _offsetAnimation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -16.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -16.0, end: 16.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 16.0, end: -16.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -16.0, end: 16.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 16.0, end: 0.0), weight: 1),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _triggerShake() {
    _controller.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<PinBloc, PinState>(
          listener: (context, state) {
            if (state.enteredPin.length == 4 && !state.isError) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            }
            if (state.isError) {
              _triggerShake(); // trigger shake animation
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Incorrect PIN")),
              );
            }
          },
          builder: (context, state) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 130),

                // Profile avatar
                const CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage("assets/profile_pic.jpg"),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Sathish",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 24),

                // PIN dots with shake animation
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(_offsetAnimation.value, 0),
                      child: child,
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      4,
                          (index) => Container(
                        margin: const EdgeInsets.all(6),
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: index < state.enteredPin.length
                              ? Colors.blue
                              : Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.blue, width: 1.5),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Number Pad
                Expanded(
                  child: GridView.builder(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(horizontal: 80),
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 18,
                    ),
                    itemCount: 12,
                    itemBuilder: (context, index) {
                      if (index == 9) {
                        return const SizedBox(); // empty space
                      } else if (index == 11) {
                        return _circleButton(
                          child: const Icon(Icons.backspace,
                              color: Colors.black),
                          onTap: () =>
                              context.read<PinBloc>().add(DeleteDigit()),
                        );
                      } else {
                        String number =
                        (index == 10) ? "0" : (index + 1).toString();
                        return _circleButton(
                          child: Text(
                            number,
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          onTap: () => context
                              .read<PinBloc>()
                              .add(AddDigit(number)),
                        );
                      }
                    },
                  ),
                ),

                // Reset button
                TextButton(
                  onPressed: () => context.read<PinBloc>().add(ResetPin()),
                  child: const Text(
                    "Reset",
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // Custom circle button
  Widget _circleButton({required Widget child, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(2, 3),
            ),
          ],
        ),
        child: Center(child: child),
      ),
    );
  }
}
