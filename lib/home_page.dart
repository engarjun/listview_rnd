import 'package:flutter/material.dart';
import 'package:listview_rnd/class/todo_list.dart';
import 'package:listview_rnd/inputdata/input_data.dart';
import 'package:listview_rnd/update_data/update_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {


  List<TodoList> todoList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'List View status',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),

      body: ListView.builder(
        itemCount: todoList.length,
        itemBuilder: (context, index) {
          TodoList todo = todoList[index];
          return ListTile(
            leading: Text('${todo.id}',style: TextStyle(fontWeight: FontWeight.bold),),
            title: Text(todo.title,style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                    Container(
                      height: 100,
                        width: 100,
                        child: Image.network("${todo.img}")

                    ),
                SizedBox(height: 5,),

                Text(todo.description,style: TextStyle(fontSize: 20),),


              ],
            ),
            trailing: PopupMenuButton<ProductOption>(
                itemBuilder: (context){
                  return [
                    PopupMenuItem(value: ProductOption.update,child: Text('Update')),
                    PopupMenuItem(value: ProductOption.delete,child: Text('Delete')),
                  ];
                },
              onSelected: (ProductOption selectionOption)async {
                  if(selectionOption == ProductOption.delete){
                   setState(() {
                     todoList.remove(todo);
                   });
                  }
                  else
                    {
                     TodoList? todos =   await   Navigator.push(context, MaterialPageRoute(builder: (context)=> UpdateData(todoList: todo,)));
                     if(todos != null){
                       setState(() {
                         todoList[index] = todos;
                       });
                     }
                    }
              },

                ) ,
          );
        },
      ),

      floatingActionButton: FloatingActionButton(onPressed: () async {
       // Notes Here
        int a = 0;
        a += todoList.isNotEmpty ? todoList.last.id : 0;
        TodoList? todo = await  Navigator.push(context, MaterialPageRoute(builder: (context)=> InputData(
        id: a + 1,

     )));

     if(todo != null){

       setState(() {
         todoList.add(todo);
       });
     }

      },child: Icon(Icons.add),),
    );
  }




}


enum ProductOption{
  update,
  delete
}