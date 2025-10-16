import 'package:flutter/material.dart';
import 'package:listview_rnd/class/todo_list.dart';

class InputData extends StatefulWidget {
  final int id;
  const InputData({super.key, required this.id,  });

  @override
  State<InputData> createState() => _InputDataState();
}

class _InputDataState extends State<InputData> {
  
  List<TodoList> todoList = [];
  
  final TextEditingController _titleEditingController = TextEditingController();
  final TextEditingController _imgEditingController = TextEditingController();
  final TextEditingController _descEditingController = TextEditingController();

  final GlobalKey<FormState> _keyForm = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'List Data Input status',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),

      body: Form(
        key: _keyForm,

        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(

                  textInputAction: TextInputAction.next,
                  controller: _titleEditingController,
                  decoration: InputDecoration(

                    hintText: 'Type your title',
                    label: Text('Type your title'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
            
                  validator: (value){
                    if(value == null || value.isEmpty){
            
                     return 'Type your title ';
                     // _titleEditingController.text = "Not found";
                    }
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  textInputAction: TextInputAction.next,
                  controller: _imgEditingController,
                  decoration: InputDecoration(
                    hintText: 'Type your title',
                    label: Text('Type your title'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
            
                  validator: (value){
                    if(value == null || value.isEmpty){
            
                      return 'Type your title ';
                      // _titleEditingController.text = "Not found";
                    }
                  },
                ),
                const SizedBox(height: 20),
                TextFormField(
                  textInputAction: TextInputAction.next,
                  maxLines: 4,
                  controller: _descEditingController,
                  decoration: InputDecoration(
                    hintText: 'Type your description',
                    label: Text('Type your description'),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value){
                    if(value == null || value.isEmpty){
            
                      return 'Type your description ';
                      // _titleEditingController.text = "Not found";
                    }
                  },
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                     if( _keyForm.currentState!.validate()) {
                       TodoList todo = TodoList(id: widget.id,
                           img: _imgEditingController.text.trim(),
                           title: _titleEditingController.text,
                           description: _descEditingController.text);
                       Navigator.pop(context, todo);
                     }
            
                    },
                    child: Text(
                      'Save',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
