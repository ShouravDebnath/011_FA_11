import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class Task extends StatelessWidget {
  const Task({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Developer Profile"),
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: Container(
          margin: EdgeInsets.all(16),
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black, blurRadius: 10)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              // Avatar + Name
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage("https://scontent.fdac145-1.fna.fbcdn.net/v/t39.30808-6/600489865_1334009178409315_6953220455880228320_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeEY_c1As_rdH5Z-SYjbb97HAzk-iC2yu6cDOT6ILbK7p8WRUr5JWOo3RPR_WxGALmfWoITQd8a24-hwpXtfPoP5&_nc_ohc=0isPU4AiJesQ7kNvwHFmOT0&_nc_oc=Ado_Lr3zpgem_bkJ1o7LY3g2cpZEnRB7BvZAAysHuM3Ow4b6YhNrmFdPOEs6HmRN1KE&_nc_zt=23&_nc_ht=scontent.fdac145-1.fna&_nc_gid=5eC17H94oc4h4jTaxPma_w&_nc_ss=7a2a8&oh=00_Af6AouNMqRfxXSnR92PzKDwS6gZGiTY5nvXXHXRNjiuHOw&oe=6A0FBC20"),
                  ),
                  SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Shourav Debnath", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text("CSE - 63rd Batch"),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 16),
                          Text("Sylhet, Bangladesh")
                        ],
                      )
                    ],
                  )
                ],
              ),

              Divider(height: 30),

              // Stats
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  buildStat("12", "Posts", Colors.orange),
                  buildStat("340", "Followers", Colors.green),
                  buildStat("98", "Following", Colors.blue),
                ],
              ),

              Divider(height: 30),

              // Skills
              Wrap(
                spacing: 10,
                children: [
                  buildChip("Flutter", Colors.orange),
                  buildChip("Dart", Colors.blue),
                  buildChip("UI/UX", Colors.green),
                  buildChip("Git", Colors.purple),
                  buildChip("Firebase", Colors.deepOrange),
                ],
              ),

              SizedBox(height: 10),

              Divider(),
              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent),
                    onPressed: () {},
                    icon: Icon(Icons.person_add, color: Colors.white),
                    label: Text("Follow", style: TextStyle(color: Colors.white)),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                    onPressed: () {},
                    icon: Icon(Icons.message, color: Colors.white),
                    label: Text("Message", style: TextStyle(color: Colors.white)),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

  Widget buildStat(String number, String label, Color color) {
    return Column(
      children: [
        Text(number, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
        SizedBox(height: 4),
        Text(label),
      ],
    );
  }

  Widget buildChip(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: TextStyle(color: Colors.white)),
    );
  }