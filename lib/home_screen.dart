import 'package:flutter/material.dart';

enum HeightType { cm, feetInch }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HeightType heightType = HeightType.cm;

  final weightCtr= TextEditingController();
  final cmCtr=TextEditingController();
  final feetCtr=TextEditingController();
  final inchCtr=TextEditingController();

   String _bmiResult='';
   String? category;
   String categoryResult(double bmi){
     if(bmi <18.5) return "UnderWeight";
     if(bmi <25) return "Normal";
     if(bmi <30) return "Overweight";
     return "Obese";
   }



  double? cmTom(){
    final cm=double.tryParse(cmCtr.text.trim());
    if(cm == null || cm <=0) return null;
    return cm/100.0;
  }
  
  double? feetInchTom(){
    final feet = double.tryParse(feetCtr.text.trim());
    final inch =double.tryParse(inchCtr.text.trim());
    if(feet ==null || feet <=0 || inch ==null || inch <=0){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid value")));
      return null;
    }
    final toTalInch =feet*12+inch;
    if(toTalInch <=0){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid Value")));
      return null;
    }
    return toTalInch * 0.0254;

  }

  void _calculator(){
    final weight =double.tryParse(weightCtr.text.trim());
    if(weight==null || weight <=0){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid value")));
      return ;
    }
    final m =heightType==HeightType.cm?cmTom():feetInchTom();
    if(m==null){
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid value")));
      return;
    }
    final bmi = weight/(m*m);
     final cat=categoryResult(bmi);



    setState(() {
   _bmiResult=bmi.toStringAsFixed(2);
   category=cat;

    });

    weightCtr.clear();
    cmCtr.clear();
    feetCtr.clear();
    inchCtr.clear();
  }

  @override
  void dispose(){
    weightCtr.dispose();
    cmCtr.dispose();
    feetCtr.dispose();
    inchCtr.dispose();
    super.dispose();
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BMI Calculator"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      backgroundColor: Colors.grey.shade200,
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          TextFormField(
            controller: weightCtr,



            decoration: InputDecoration(
              hintText: ("Weidght (KG)"),
              suffixIcon: Icon(Icons.monitor_weight),
              label: Text("Enter Your Weidght"),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.teal),
              ),
              filled: true,
              fillColor: Colors.orange.shade200,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Height Unit",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SegmentedButton<HeightType>(
            segments: [
              const ButtonSegment<HeightType>(
                value: HeightType.cm,
                label: Text('cm'),
              ),
              const ButtonSegment<HeightType>(
                value: HeightType.feetInch,
                label: Text("Feet/inch"),
              ),
            ],
            selected: {heightType},
            onSelectionChanged: (value) =>
                setState(() => heightType = value.first),
          ),
          SizedBox(height: 5),
          if (heightType == HeightType.cm) ...[
            TextFormField(
              controller: cmCtr,
              decoration: InputDecoration(
                label: Text("Height (cm)"),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.teal),
                ),
                filled: true,
                fillColor: Colors.orange.shade200,
              ),
            ),
          ] else ...[
            Row(
              children: [
                Expanded(

                  child: TextFormField(
                    controller: feetCtr,
                    decoration: InputDecoration(
                      label: Text("Feet (')"),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.teal),
                      ),
                      filled: true,
                      fillColor: Colors.orange.shade200,
                    ),
                  ),
                ),

                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: inchCtr,
                    decoration: InputDecoration(
                      label: Text('Inch(")'),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.teal),
                      ),
                      filled: true,
                      fillColor: Colors.orange.shade200,
                    ),
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(15),
              backgroundColor: Colors.orange,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            onPressed: _calculator,
            child: Text("Show Result"),
          ),
          const SizedBox(height: 20),
          Text(
            "Result: $_bmiResult",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          Container(
            height: 200,
            width: 200,
            color: Colors.orange,
            child: Center(child: Text(
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold
              ),
                "Category: ${category}")),
          )
        ],
      ),
    );
  }
}
