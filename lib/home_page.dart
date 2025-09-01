import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
// import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List items = [
    "Apple", "Banana", "Orange", "Mango", "Grapes" 
  ];

  void generatePDF (BuildContext context) async {
    final pdf = pw.Document();

    // This will generate the pdf
    pdf.addPage(
      pw.Page(
        build: (context){
          return pw.ListView.builder(
            itemBuilder: (context, index) {
              return pw.Container(
                child: pw.Row(
                  children: [
                    pw.Text(
                      "${index + 1}",
                      style: pw.TextStyle(fontSize: 26,)
                    ),

                    pw.SizedBox(width: 20),

                    pw.Text(items[index], 
                      style: pw.TextStyle(
                          color: PdfColors.red, 
                          fontSize: 26, 
                          fontWeight: pw.FontWeight.bold
                        ),
                      )
                  ]
                ),
              );
            }, 
            itemCount: items.length
          );
        },
      )
    );

    //The code below will enable printing the pdf
    await Printing.layoutPdf(
      onLayout: (format) => pdf.save(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ListView.builder(
              shrinkWrap: true,
              itemCount: items.length,
              itemBuilder: (context, index) {
                return ListTile( 
                  leading: CircleAvatar(child: Text("${index + 1}"),),
                  title: Text(items[index]),
                );
              },
            ),

            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: () {
                generatePDF(context);
              }, 
              child: Text("Generate PDF")
            ),
          ],
        ),
      )
    );
  }
}