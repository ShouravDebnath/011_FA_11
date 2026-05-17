import 'package:flutter/material.dart';

class Task1 extends StatelessWidget {
  const Task1({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          // Top Header
          Container(
            padding: EdgeInsets.only(top: 50, bottom: 20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  Icon(Icons.settings, color: Colors.white),
                  Text("Settings", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],),
                SizedBox(height: 10),
                CircleAvatar(radius: 30, backgroundImage: NetworkImage("https://scontent.fdac145-1.fna.fbcdn.net/v/t39.30808-6/600489865_1334009178409315_6953220455880228320_n.jpg?_nc_cat=101&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeEY_c1As_rdH5Z-SYjbb97HAzk-iC2yu6cDOT6ILbK7p8WRUr5JWOo3RPR_WxGALmfWoITQd8a24-hwpXtfPoP5&_nc_ohc=0isPU4AiJesQ7kNvwHFmOT0&_nc_oc=Ado_Lr3zpgem_bkJ1o7LY3g2cpZEnRB7BvZAAysHuM3Ow4b6YhNrmFdPOEs6HmRN1KE&_nc_zt=23&_nc_ht=scontent.fdac145-1.fna&_nc_gid=5eC17H94oc4h4jTaxPma_w&_nc_ss=7a2a8&oh=00_Af6AouNMqRfxXSnR92PzKDwS6gZGiTY5nvXXHXRNjiuHOw&oe=6A0FBC20"),),
                SizedBox(height: 10),
                Text("Shourav Debnath", style: TextStyle(color: Colors.white, fontSize: 18)),
                Text("CSE - 63rd Batch", style: TextStyle(color: Colors.white)),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  child: Text("Edit Profile"),
                )
              ],
            ),
          ),

          SizedBox(height: 10),

          // List
          buildTile(Icons.person, "My Profile", "View & edit your info", Colors.blue),
          buildTile(Icons.visibility, "Privacy", "Manage permissions", Colors.red),
          buildTile(Icons.security, "Security", "Password & 2FA", Colors.green),

          SizedBox(height: 10),

          buildTile(Icons.dark_mode, "Dark Mode", "", Colors.purple),
          buildTile(Icons.notifications, "Notifications", "", Colors.orange),
          buildTile(Icons.language, "Language", "Bangla", Colors.teal),

          Spacer(),

          // Logout Button
          Container(
            margin: EdgeInsets.all(16),
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {},
              child: Text("Log Out"),
            ),
          )
        ],
      ),
    );
  }
}

  Widget buildTile(IconData icon, String title, String subtitle, Color color) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color,
        child: Icon(icon, color: Colors.white),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
    );
  }