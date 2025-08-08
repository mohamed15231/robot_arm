import 'package:flutter/material.dart';

import '../app/widgets.dart';
import '../helper/sharedpreference_get_save_data.dart';

class ArmRobot extends StatefulWidget {
  const ArmRobot({super.key});

  @override
  State<ArmRobot> createState() => _ArmRobotState();
}

class _ArmRobotState extends State<ArmRobot> {
  double sliderValue1 = SharedPreferenceGetData.getMotor1() ?? 0.0;
  String labelText1 = "Motor 1";

  double sliderValue2 = SharedPreferenceGetData.getMotor2() ?? 0.0;
  String labelText2 = "Motor 2";

  double sliderValue3 = SharedPreferenceGetData.getMotor3() ?? 0.0;
  String labelText3 = "Motor 3";

  double sliderValue4 = SharedPreferenceGetData.getMotor4() ?? 0.0;
  String labelText4 = "Motor 4";

  double sliderValue5 = SharedPreferenceGetData.getMotor5() ?? 0.0;
  String labelText5 = "Motor 5";

  double sliderValue6 = SharedPreferenceGetData.getMotor6() ?? 0.0;
  String labelText6 = "Motor 6";

  bool isRun=false;



  double sliderValue1Save=0;
  double sliderValue2Save=0;
  double sliderValue3Save=0;
  double sliderValue4Save=0;
  double sliderValue5Save=0;
  double sliderValue6Save=0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          MotorSlid(
            sliderValue: sliderValue1,
            labelText: labelText1,
            onchange: (value) {
              sliderValue1 = value;
              setState(() {});
            },
          ),

          MotorSlid(
            sliderValue: sliderValue2,
            labelText: labelText2,
            onchange: (value) {
              sliderValue2 = value;
              setState(() {});
            },
          ),

          MotorSlid(
            sliderValue: sliderValue3,
            labelText: labelText3,
            onchange: (value) {
              sliderValue3 = value;
              setState(() {});
            },
          ),

          MotorSlid(
            sliderValue: sliderValue4,
            labelText: labelText4,
            onchange: (value) {
              sliderValue4 = value;
              setState(() {});
            },
          ),

          MotorSlid(
            sliderValue: sliderValue5,
            labelText: labelText5,
            onchange: (value) {
              sliderValue5 = value;
              setState(() {});
            },
          ),
          MotorSlid(
            sliderValue: sliderValue6,
            labelText: labelText6,
            onchange: (value) {
              sliderValue6 = value;
              setState(() {});
            },
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomElevatedButton(
                textButton: "Save Pose",
                onPressed: () {
                  print("SharedPreferenceGetData.getMotor1()");
                  SharedPreferenceGetData.saveMotor1(sliderValue1);
                  SharedPreferenceGetData.saveMotor2(sliderValue2);
                  SharedPreferenceGetData.saveMotor3(sliderValue3);
                  SharedPreferenceGetData.saveMotor4(sliderValue4);
                  SharedPreferenceGetData.saveMotor5(sliderValue5);
                  SharedPreferenceGetData.saveMotor6(sliderValue6);



                  setState(() {

                  });


                  print("SharedPreferenceGetData.getMotor1()");
                  print(SharedPreferenceGetData.getMotor1());
                },
              ),
              SizedBox(width: 5),

              CustomElevatedButton(textButton: "Run ", onPressed: () {
                sliderValue1Save=SharedPreferenceGetData.getMotor1() ?? 0.0;
                sliderValue2Save=SharedPreferenceGetData.getMotor2()??0.0;
                sliderValue3Save=SharedPreferenceGetData.getMotor3()??0.0;
                sliderValue4Save=SharedPreferenceGetData.getMotor4()??0;
                sliderValue5Save=SharedPreferenceGetData.getMotor5()??0;
                sliderValue6Save=SharedPreferenceGetData.getMotor6()??0;
                isRun=true;
                setState(() {

                });

              }),
              SizedBox(width: 5),

              CustomElevatedButton(
                textButton: "Reset",
                onPressed: () {
                  sliderValue1 = 0;
                  sliderValue2 = 0;
                  sliderValue3 = 0;
                  sliderValue4 = 0;
                  sliderValue5 = 0;
                  sliderValue6 = 0;
                  setState(() {});
                  SharedPreferenceGetData.saveMotor1(sliderValue1);
                  SharedPreferenceGetData.saveMotor2(sliderValue2);
                  SharedPreferenceGetData.saveMotor3(sliderValue3);
                  SharedPreferenceGetData.saveMotor4(sliderValue4);
                  SharedPreferenceGetData.saveMotor5(sliderValue5);
                  SharedPreferenceGetData.saveMotor6(sliderValue6);
                },
              ),
            ],
          ),

          SizedBox(height: 20),
          if(isRun)
          Column(
            children: [
              Container(
                color: Colors.blue,
                height: 30,
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(
                    width: 16,
                    child: Text("1",

                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.white,)),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                  width: 1,
                  color: Colors.white,
                  ),
                  SizedBox(
                    width:5,
                  ),

                  Expanded(
                    child: Text(labelText1
                      ,style: TextStyle(
                      color: Colors.white,
                          fontSize: 10

                        )),


                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width:5,
                  ),

                  Expanded(
                    child: Text(labelText2,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10



                      ,)


                    ),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Expanded(
                    child: Text(labelText3,


                        style: TextStyle(
                          fontSize: 10,

                          color: Colors.white,

                        )
                    ),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Expanded(
                    child: Text(labelText4,

                        style: TextStyle(
                          fontSize: 10,

                          color: Colors.white,

                        )
                    ),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Expanded(
                    child: Text(labelText5,

                        style: TextStyle(
                          fontSize: 10,

                          color: Colors.white,

                        )
                    ),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Expanded(
                    child: Text(labelText6,

                        style: TextStyle(
                          color: Colors.white,
                            fontSize: 10


                        )
                    ),
                  ),

                ]),
              ),
              SizedBox(
                width: double.infinity,
                height: 1,
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 10,
                      blurRadius: 5,
                      offset: Offset(0, 3), // اتجاه الظل: x (يمين/شمال), y (فوق/تحت)
                    ),
                  ],
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(
                    width: 16,
                    child: Text("Id",

                        style: TextStyle(
                          color: Colors.grey,)),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.grey,
                  ),
                  SizedBox(
                    width:5,
                  ),

                  Expanded(
                    child: Text(
                        "${sliderValue1Save.round()}" ,style: TextStyle(
                          color: Colors.black,)),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.grey,
                  ),
                  SizedBox(
                    width:5,
                  ),

                  Expanded(
                    child: Text("${sliderValue2Save.round()}",
                        style: TextStyle(
                          color: Colors.black,)
                    ),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.grey,
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Expanded(
                    child: Text("${sliderValue3Save.round()}",
                        style: TextStyle(
                          color: Colors.black,)
                    ),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.grey,
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Expanded(
                    child: Text("${sliderValue4Save.round()}",
                        style: TextStyle(
                          color: Colors.black,)
                    ),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.grey,
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Expanded(
                    child: Text("${sliderValue5Save.round()}",
                        style: TextStyle(
                          color: Colors.black,)
                    ),
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Container(height:30 ,
                    width: 1,
                    color: Colors.grey,
                  ),
                  SizedBox(
                    width:5,
                  ),
                  Expanded(
                    child: Text("${sliderValue6Save.round()}",
                        style: TextStyle(
                          color: Colors.black,)
                    ),
                  ),

                ]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
