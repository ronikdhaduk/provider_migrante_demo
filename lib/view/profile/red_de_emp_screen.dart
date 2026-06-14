import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';

class RedDeEmpScreen extends StatefulWidget {
  const RedDeEmpScreen({super.key});

  @override
  State<RedDeEmpScreen> createState() => _RedDeEmpScreenState();
}

class _RedDeEmpScreenState extends State<RedDeEmpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Red de empleo", backgroundColor: appTheme.active2, context: context,),

      body: Center(
        child: ElevatedButton(onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context) => FirstHookClass()));
        }, child: Text("FirstHookClass", style: TextStyle(color: Colors.black),)),
      ),
    );
  }
}


class FirstHookClass extends HookWidget{
  const FirstHookClass({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = useState(0);

    // Equivalent of initState and dispose
    useEffect(() {
      print("🔵 initState equivalent: Widget initialized");

      // Dispose logic
      return () {
        print("🔴 dispose equivalent: Widget disposed");
      };
    }, []); // Empty list means run only once when widget is mounted


    return Scaffold(
      appBar: customAppBar(title: "Flutter Hook", backgroundColor: appTheme.active2, context: context,),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("You have pushed the button this many times: "),
            Text("${counter.value}", style: TextStyle(fontSize: 25),),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(onPressed: (){
        counter.value ++ ;
      }, child: Icon(Icons.add),),
    );
  }
}
