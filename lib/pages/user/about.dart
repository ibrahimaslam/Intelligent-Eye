import 'package:flutter/material.dart';

class About extends StatefulWidget {
  const About({Key? key}) : super(key: key);

  @override
  _AboutState createState() => _AboutState();
}

class _AboutState extends State<About> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/img/bckgrnd.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.2), BlendMode.darken),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                height: 30,
              ),
              const Center(
                child: CircleAvatar(
                  backgroundColor: Colors.white70,
                  radius: 90,
                  child: CircleAvatar(
                    radius: 80,
                    backgroundImage: AssetImage('assets/img/aneeqa.jpg'),
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Center(
                child: Column(
                  children: const [
                    Text("Aneeqa Gohar",style: TextStyle(fontSize: 25)),
                    SizedBox(height: 10,),
                    Text("Founder",style: TextStyle(fontSize: 15)),
                    SizedBox(height: 10,),
                    Padding(
                      padding: EdgeInsets.all(15.0),
                      child: Text("The world of computers is growing at an un-recordable rate everyday, computers are the most influential tools in our lives, they are our present and future."
                          "In my opinion nothing on the planet can measure the exponential growth and excitement in the computing industry, and I am glad to be part of it. ",
                          style: TextStyle(fontSize: 15)),
                    ),
                  ],
                ),

              ),
          const SizedBox(
            height: 30,
          ),
          const Center(
            child: CircleAvatar(
              backgroundColor: Colors.white70,
              radius: 90,
              child: CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage('assets/img/ibrahim.png'),
              ),
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          Center(
            child: Column(
              children: const [
                Text("Ibrahim Aslam",style: TextStyle(fontSize: 25)),
                SizedBox(height: 10,),
                Text("Founder",style: TextStyle(fontSize: 15)),
                SizedBox(height: 10,),
                Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Text("I find it amazing to watch as the digital revolution sculpts society "
                      "at a rate that has never before been seen; there is so much to still be discovered."
                      " AI is a topic that particularly interests me, stemming from my studies."
                      "I find it incredible to think that technology has reached the point "
                      "that we're solving problems that were once thought to be impossible. "
                      "I am looking forward to becoming part of the next generation of computer scientists, "
                      "to bring new ideas to the table and build on the work of todays greatest minds.",
                      style: TextStyle(fontSize: 15)),
                ),
              ],
            ),),
              const SizedBox(
                height: 30,
              ),
              const Center(
                child: CircleAvatar(
                  backgroundColor: Colors.white70,
                  radius: 90,
                  child: CircleAvatar(
                    radius: 80,
                    backgroundImage: AssetImage('assets/img/mohasin.jpg'),
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              Center(
                child: Column(
                  children: const [
                    Text("Mohasin Mudassar",style: TextStyle(fontSize: 25)),
                    SizedBox(height: 10,),
                    Text("Founder",style: TextStyle(fontSize: 15)),
                    SizedBox(height: 10,),
                    Padding(
                      padding: EdgeInsets.all(15.0),
                      child: Text("I am very much interested in Machine and Deep Learning because in the end , I will be able to contribute my knowledge of Electrical and Computer Science in area of research and move ahead. I would love to expand my knowledge bank and share it open-source to all."
                          "Studying computer science will help you to develop problem-solving, critical thinking and complex analytical skills. Skills such as these are especially useful for specialists working with complex algorithms and big data to create instructions and understand design patterns.",
                          style: TextStyle(fontSize: 15)),
                    ),
                  ],
                ),)
            ],
          ),
        ),
      ),
    );
  }
}
