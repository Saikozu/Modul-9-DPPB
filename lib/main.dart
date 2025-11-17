import 'package:flutter/material.dart';

void main() => runApp( MyApp());

class MyApp extends StatelessWidget {
 MyApp({super.key});

  Widget titleSection = Container(
  padding: const EdgeInsets.all(32),
  child: Row(
    children: [
      Expanded(
        /* soal a*/
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /* soal b*/
            Container(
              padding: const EdgeInsets.only(bottom: 0),
              child: const Text(
                'Gunung Ciremai',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              'Apuy, Majalengka, Jawa Barat',
              style: TextStyle(
                color: Colors.grey[500],),
            ),
          ],
        ),
      ),
      /* soal c*/
      Icon(
        Icons.star,
        color: Colors.red[500],
      ),
      const Text('41'),
    ],
  ),
);

  @override
  Widget build(BuildContext context) {

    Color color = Theme.of(context).primaryColor;

    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildButtonColumn(color, Icons.call, 'CALL'),
        _buildButtonColumn(color, Icons.near_me, 'ROUTE'),
        _buildButtonColumn(color, Icons.share, 'SHARE'),
      ],
    );
    Widget textSection = Container(
      padding: const EdgeInsets.all(32), // Padding di semua sisi 
      child: const Text(
        'Gunung Ciremai, dengan puncaknya 3.078 MDPL, merupakan '
        'gunung tertinggi di Jawa Barat. Puncaknya, seperti '
        'Puncak St. Burhanudin yang ada di foto, menawarkan pemandangan '
        'luar biasa ke lautan awan dan dataran rendah.'
        '\n\nPembuat Aplikasi: \n'
        'Reysa Tridesta Caesyar - 707012400068',
        softWrap: true, // Teks bakal nge-wrap 
        textAlign: TextAlign.justify, // Rata kanan kiri
      ),
    );
   return MaterialApp(
      title: 'Flutter layout: Nama dan NIM Anda',
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter layout demo')),
        body: Column(
          children: [
            Image.asset(
              'assets/images/gambar.jpg',
              width: 600,
              height: 240,
              fit: BoxFit.cover,
            ),
            titleSection,
            buttonSection, 
            textSection,
          ],
        ),
      ),
    ); 
  }
  Column _buildButtonColumn(Color color, IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Container(
          margin: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}