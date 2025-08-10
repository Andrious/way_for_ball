//
import '/src/model.dart';
//
import '/src/view.dart';

// ignore: avoid_classes_with_only_static_members
///
class Volume {
  ///
  static Future<void> show(BuildContext context) async {
    double _currentSliderValue = 100;
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xff1e3266),
        content: SizedBox(
          width: 100,
          child: Wrap(
            alignment: WrapAlignment.center,
            children: [
              const Text(
                'Volume',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SoundSlider(
                onChanged: (value) {
                  _currentSliderValue = value;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  SharedPrefUtils.volume = _currentSliderValue.toString();
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff356cb1),
                ),
                child: const Text('OK'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

///
class SoundSlider extends StatefulWidget {
  ///
  const SoundSlider({Key? key, required this.onChanged}) : super(key: key);

  ///
  final void Function(double) onChanged;

  @override
  State<SoundSlider> createState() => _SoundSliderState();
}

class _SoundSliderState extends State<SoundSlider> {
  double _currentSliderValue = double.parse(SharedPrefUtils.volume);

  @override
  Widget build(BuildContext context) {
    return Slider(
      value: _currentSliderValue,
      max: 100,
      divisions: 5,
      activeColor: const Color(0xff356cb1),
      label: _currentSliderValue.round().toString(),
      onChanged: (double value) {
        setState(() {
          _currentSliderValue = value;
          widget.onChanged(value);
        });
      },
    );
  }
}
