import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

String gender = 'Male';
int height = 150;
int weight = 60;
int age = 25;
bool result = false;

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF24263B),
      appBar: AppBar(
        title: Material(
          color: Colors.transparent,
          child: Text(
            'BMI Calculator',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: Color(0xFF333244),
        centerTitle: true,
        toolbarHeight: 80,
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(height: 30),
          Row(
            children: [
              SizedBox(width: 20),
              Expanded(
                child: InkWell(
                  splashColor: Colors.blue[700],
                  onTap: () {
                    setState(() {
                      gender = 'Male';
                    });
                  },
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: gender == 'Male'
                          ? Colors.blue[700]
                          : Colors.grey[800],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.male, size: 70, color: Colors.white),
                        Text(
                          'Male',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(width: 20),

              Expanded(
                child: InkWell(
                  splashColor: Colors.pink[700],
                  onTap: () {
                    setState(() {
                      gender = 'Female';
                    });
                  },
                  child: Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: gender == 'Female'
                          ? Colors.pink[700]
                          : Colors.grey[800],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.female, size: 60, color: Colors.white),
                        Text(
                          'Female',
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(width: 20),
            ],
          ),

          Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFF333244),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                Text(
                  'Height',
                  style: TextStyle(color: Colors.white, fontSize: 25),
                ),
                SizedBox(height: 10),
                Text(
                  '$height cm',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Slider(
                  value: height.toDouble(),
                  min: 100,
                  max: 250,
                  onChanged: (double newHeight) {
                    setState(() {
                      height = newHeight.round();
                    });
                  },
                ),
              ],
            ),
          ),

          Row(
            children: [
              SizedBox(width: 20),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Wight',
                        style: TextStyle(color: Colors.white, fontSize: 25),
                      ),
                      SizedBox(height: 10),
                      Text(
                        '$weight kg',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FloatingActionButton(
                            heroTag: null,
                            shape: CircleBorder(),
                            backgroundColor: Colors.grey[600],
                            onPressed: () {
                              setState(() {
                                weight = weight + 1;
                              });
                            },
                            child: Icon(Icons.add, color: Colors.white),
                          ),
                          SizedBox(width: 10),
                          FloatingActionButton(
                            heroTag: null,
                            shape: CircleBorder(),
                            backgroundColor: Colors.grey[600],
                            onPressed: () {
                              setState(() {
                                weight = weight - 1;
                              });
                            },
                            child: Icon(Icons.minimize, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(width: 20),

              Expanded(
                child: Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey[800],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Age',
                        style: TextStyle(color: Colors.white, fontSize: 25),
                      ),
                      SizedBox(height: 10),
                      Text(
                        '$age',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FloatingActionButton(
                            heroTag: null,
                            shape: CircleBorder(),
                            backgroundColor: Colors.grey[600],
                            onPressed: () {
                              setState(() {
                                age = age + 1;
                              });
                            },
                            child: Icon(Icons.add, color: Colors.white),
                          ),
                          SizedBox(width: 10),
                          FloatingActionButton(
                            heroTag: null,
                            shape: CircleBorder(),
                            backgroundColor: Colors.grey[600],
                            onPressed: () {
                              setState(() {
                                age = age - 1;
                              });
                            },
                            child: Icon(Icons.minimize, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(width: 10),
            ],
          ),

          SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MaterialButton(
                  height: 70,
                  onPressed: () {
                    Navigator.pushNamed(context, '/calc');
                  },
                  color: Colors.pinkAccent,
                  child: Center(
                    child: Text(
                      "Calculate",
                      style: TextStyle(fontSize: 25, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
