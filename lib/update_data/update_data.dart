import 'package:flutter/material.dart';
import 'package:listview_rnd/class/todo_list.dart';

class UpdateData extends StatefulWidget {
  const UpdateData({super.key, required this.todoList,   });

  final TodoList todoList;

  @override
  State<UpdateData> createState() => _UpdateDataState();
}

class _UpdateDataState extends State<UpdateData> {
  
 // List<TodoList> todoList = [];

  
  final TextEditingController _titleEditingController = TextEditingController();
  final TextEditingController _imgEditingController = TextEditingController();
  final TextEditingController _descEditingController = TextEditingController();

  final GlobalKey<FormState> _keyForm = GlobalKey<FormState>();

@override
  void initState() {
    super.initState();
    _titleEditingController.text = widget.todoList.title;
    _descEditingController.text = widget.todoList.description;
    _imgEditingController.text = widget.todoList.img!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'List Data Update status',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),

      body: Form(
        key: _keyForm,

        child: Padding(
          padding: const EdgeInsets.all(16),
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
              Expanded(
                child: TextFormField(
                  textInputAction: TextInputAction.next,
                  controller: _descEditingController,
                  maxLines: 4,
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
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                   if( _keyForm.currentState!.validate()) {
                     TodoList todo = TodoList(id: widget.todoList.id,
                         title: _titleEditingController.text.trim(),
                         img: _imgEditingController.text.trim(),
                         description: _descEditingController.text.trim());
                     Navigator.pop(context, todo);
                   }

                  },
                  child: Text(
                    'Update',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
