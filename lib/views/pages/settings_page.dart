import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/pages/expanded_flexible_page.dart';
import 'package:flutter_application_1/views/pages/profile_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.title});

  final String title;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController textcontroller = TextEditingController();
  bool? isChecked = false;
  bool isSwitched = false;
  double sliderValue = 0.0;
  String? dropDownMenuItem = "e1";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        leading: BackButton(
          onPressed: () {
            Navigator.maybePop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.teal,
                      duration: Duration(seconds: 3),
                      behavior: SnackBarBehavior.floating,
                      margin: EdgeInsets.all(5),
                      padding: EdgeInsets.all(10),
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      showCloseIcon: true,
                      content: Text("This is a snackBar"),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: Text("Open SnackBar!"),
              ),

              Divider(
                thickness: 5,
                color: Colors.tealAccent,
                endIndent: 70,
                indent: 70,
              ),

              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text("ALert DIalog"),
                        content: Text("This is the content gng"),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return ProfilePage();
                                  },
                                ),
                              );
                            },
                            child: Text("Continue"),
                          ),
                          FilledButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("Close"),
                          ),
                        ],
                        icon: Icon(Icons.dangerous_outlined),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      );
                    },
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: Text("Open DialogBox!"),
              ),

              DropdownButton(
                value: dropDownMenuItem,
                borderRadius: BorderRadius.circular(10.0),
                dropdownColor: Colors.amber,
                menuMaxHeight: 50.0,
                underline: const SizedBox(),
                isExpanded: true,
                items: [
                  DropdownMenuItem(value: "e1", child: Text("Element 1")),
                  DropdownMenuItem(value: "e3", child: Text("Element 3")),
                  DropdownMenuItem(value: "e4", child: Text("ELement 4")),
                ],
                onChanged: (String? value) {
                  setState(() {
                    dropDownMenuItem = value;
                  });
                },
              ),
              TextField(
                controller: textcontroller,
                decoration: InputDecoration(border: OutlineInputBorder()),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.search,
                onEditingComplete: () {
                  setState(() {});
                },
              ),
              Text(textcontroller.text),

              Checkbox(
                tristate: true,
                shape: CircleBorder(),
                value: isChecked,
                onChanged: (bool? newValue) {
                  setState(() {
                    isChecked = newValue;
                  });
                },
              ),
              CheckboxListTile(
                tristate: true,
                controlAffinity: ListTileControlAffinity.leading,
                secondary: Icon(Icons.home),
                subtitle: Text("booy "),
                title: Text("Click Me BOOY!"),
                value: isChecked,
                onChanged: (bool? newValue) {
                  setState(() {
                    isChecked = newValue;
                  });
                },
              ),
              Switch.adaptive(
                value: isSwitched,
                onChanged: (bool newValue) {
                  setState(() {
                    isSwitched = newValue;
                  });
                },
              ),
              SwitchListTile(
                title: Text("Switch Me!"),
                value: isSwitched,
                onChanged: (bool newValue) {
                  setState(() {
                    isSwitched = newValue;
                  });
                },
              ),
              Slider.adaptive(
                max: 10.0,
                value: sliderValue,
                divisions: 10,
                onChanged: (double value) {
                  setState(() {
                    sliderValue = value;
                  });
                  print(value);
                },
              ),
              InkWell(
                splashColor: Colors.teal,
                splashFactory: InkRipple.splashFactory,
                onTap: () {
                  print("here is your image gng");
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  color: Colors.white10,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ExpandedFlexiblePage();
                      },
                    ),
                  );
                },
                label: Text("show Expaned and FlexBox"),
                icon: Icon(Icons.home),
              ),
              ElevatedButton(onPressed: () {}, child: Text("Normal Button")),
              OutlinedButton(onPressed: () {}, child: Text("Outlined Button")),
              BackButton(),
              FilledButton(onPressed: () {}, child: Text("Filled Button")),
              TextButton(onPressed: () {}, child: Text("Text Button")),
              CloseButton(),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.emoji_emotions_outlined),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
