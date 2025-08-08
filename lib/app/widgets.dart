import 'package:flutter/material.dart';

class MotorSlid extends StatefulWidget {
   const MotorSlid({super.key,
    required this.sliderValue,
     required this.labelText,
     required this.onchange


  });

   final double sliderValue;
   final String labelText;
   final void Function(double)? onchange;


   @override
  State<MotorSlid> createState() => _MotorSlidState();
}

class _MotorSlidState extends State<MotorSlid> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.labelText,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20
            ),
          ),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: widget.sliderValue,
                  min: 0,
                  max: 100,
                  divisions: 100,

                  onChanged: widget.onchange,
                ),
              ),
              Text("${widget.sliderValue.round()}°",
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                ),
              )
            ],

          ),


        ],
      ),
    );
  }
}

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({super.key,
  required this.textButton,
    required this.onPressed
  });

  final String textButton;
  final void Function() onPressed;


  @override
  Widget build(BuildContext context) {
    return    ElevatedButton(
      onPressed:onPressed,
      style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(Colors.blue),


          shape: WidgetStateProperty.all(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10)
          ))
      ),
      child:  Text(textButton,
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}

