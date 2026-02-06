import 'package:flutter/material.dart';

void main() => runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    )
);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage('assets/images/place2.jpeg' ) ,
                    fit: BoxFit.cover)
            ),
            child: Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      colors: [Colors.black.withOpacity(.9) , Colors.black.withOpacity(.3)])
              ),

              child: Padding(padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      height: 250,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          makeItem(image: 'assets/images/ahram.jpeg' , name: "Pyramids" , mi: "2.2 mi"),
                          makeItem(image: 'assets/images/two.jpeg' , name: "Egypt Museum", mi: "2.5 mi"),
                          makeItem(image: 'assets/images/one.jpeg' , name: "Qaitbay " , mi: "3.7 mi"),
                        ],
                      ),
                    ),
                    SizedBox(height: 20,)
                  ],
                ),
              ),
            ),

          ),
          makePoint( top: 140 , left: 40),
          makePoint( top: 190 , left: 190),
          makePoint( top: 260 , left: 60),
        ],
      ),
    );
  }
  Widget makePoint({required double top, required double left}) {
    return Positioned(
      top: top,
      left: left,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 4.0, end: 6.0),
        duration: const Duration(seconds: 1),
        curve: Curves.easeOut,
        builder: (_, value, __) {
          return Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blue.withOpacity(0.3),
            ),
            child: Center(
              child: Container(
                margin: EdgeInsets.all(value),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  Widget makeItem({image , name ,  mi} ){
    return AspectRatio(aspectRatio: 2.5/2.6,
      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(image: AssetImage(image) , fit: BoxFit.cover, )
                  ),),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15 , vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text( mi, style: TextStyle(color: Colors.grey[500] , ),),
                )
              ],
            ),
            SizedBox(height: 30,),
            Text(name , style: TextStyle(color: Colors.grey[800] , fontSize: 23 , fontWeight: FontWeight.bold), ),
            SizedBox(height: 5,),
            Align(alignment: Alignment.bottomRight,
              child: Icon(Icons.star_border , color: Colors.yellow[700] , size: 30,),)
          ],
        ),
      ),
    );
  }
}
