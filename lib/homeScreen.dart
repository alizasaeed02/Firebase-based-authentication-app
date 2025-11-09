import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'welcomeScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contactnoController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final CollectionReference contact =
  FirebaseFirestore.instance.collection('contact');
  Future<void> _createOrUpdate([DocumentSnapshot? documentSnapshot]) async {
    String action = 'create';
    if (documentSnapshot != null) {
      action = 'update';
      _nameController.text = documentSnapshot['name'];
      _contactnoController.text = documentSnapshot['contactno'].toString();
      _emailController.text = documentSnapshot['email'];
    }
    await showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        builder: (BuildContext context) {
          return Padding(
            padding: EdgeInsets.only(
                top: 20,
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom + 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                TextField(
               //   keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  controller: _contactnoController,
                  decoration: const InputDecoration(
                    labelText: 'Contact',
                  ),
                ),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                  child: Text(action == 'create' ? 'Create' : 'Update'),
                  onPressed: () async {
                    final String? name = _nameController.text;
                    final double? contactno = double.tryParse(_contactnoController.text);
                    final String? email = _emailController.text;
                    if (name != null && contactno != null && email != null) {
                      if (action == 'create') {
                        await contact.add(
                            {
                              "name": name,
                              "contactno": contactno,
                              "email": email,
                            }
                        );
                      }
                      if (action == 'update') {
                        await contact
                            .doc(documentSnapshot!.id)
                            .update({"name": name, "contactno": contactno,"email": email,});
                      }
                      _nameController.text = '';
                      _contactnoController.text = '';
                      _emailController.text = '';
                      Navigator.of(context).pop();
                    }
                  },
                )
              ],
            ),
          );
        });
  }
  Future<void> _deleteProduct(String contactId) async {
    await contact.doc(contactId).delete();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('You have successfully deleted a contact')));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Welcome_Screen()));
          }, child: Text('Logout'),),
        ],
        centerTitle: true,
        backgroundColor: Colors.grey,
      ),
      backgroundColor: Colors.blueGrey,
      body: StreamBuilder(
        stream: contact.snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> streamSnapshot) {
          if (streamSnapshot.hasData) {
            return ListView.builder(
              itemCount: streamSnapshot.data!.docs.length,
              itemBuilder: (context, index) {
                final DocumentSnapshot documentSnapshot =
                streamSnapshot.data!.docs[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(documentSnapshot['name']),
                    subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(documentSnapshot['contactno'].toString()),
                      Text(documentSnapshot['email']),
                    ],
                  ),
                    trailing: SizedBox(
                      width: 100,
                      child: Row(
                        children: [
                          // edit button
                          IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () => _createOrUpdate(documentSnapshot)),
                          // delete button
                          IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () => _deleteProduct(documentSnapshot.id)
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          if (streamSnapshot.hasError) {
            return Text('Error: ${streamSnapshot.error}');
          }
          if (streamSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: Text('Waiting for data...'));
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
      // my Addbutton
      floatingActionButton: FloatingActionButton(
        onPressed: () => _createOrUpdate(),
        child: const Icon(Icons.add),
      ),
    );
  }
}