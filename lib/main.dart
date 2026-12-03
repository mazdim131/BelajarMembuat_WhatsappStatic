import 'package:flutter/material.dart';
import 'package:widget_lanjut/detail_chat.dart';
import 'package:widget_lanjut/detail_status.dart'; // 1. Import detail_status.dart




































// void main() {
//   runApp(const MyApp());
// }

// class Senders {
//   final String nama;
//   final String ringkasanPesan;
//   final String waktu;

//   Senders({
//     required this.nama,
//     required this.ringkasanPesan,
//     required this.waktu,
//   });
// }

// // 2. Tambahkan properti isiStatus pada model Status
// class Status {
//   final String nama;
//   final String waktu;
//   final String isiStatus;

//   Status({required this.nama, required this.waktu, required this.isiStatus});
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
//   }
// }

// class HomePage extends StatefulWidget {
//   final String pengirim = "Dimas Hadi Syandana";
//   final String waktu = '21.48';

//   HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   final List<Senders> senders = [
//     Senders(
//       nama: "Dimas Hadi Syandana",
//       ringkasanPesan: "Pak wifinya jelek",
//       waktu: "21.48",
//     ),
//     Senders(
//       nama: "Dizayyy",
//       ringkasanPesan: "Pak wifinya jelek",
//       waktu: "21.48",
//     ),
//   ];

//   // 3. Isi data isiStatus pada statusList
//   final List<Status> statusList = [
//     Status(
//       nama: 'Dimas Hadi Syandana',
//       waktu: '2 minutes ago',
//       isiStatus: 'Pak wifinya jelek banget hari ini 😅',
//     ),
//     Status(
//       nama: 'Dizayyy',
//       waktu: '5 minutes ago',
//       isiStatus: 'Lagi belajar Flutter lanjut!',
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 3,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text(
//             'WhatsApp',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           backgroundColor: Colors.green,
//           bottom: const TabBar(
//             indicatorColor: Colors.white,
//             tabs: [
//               Tab(icon: Icon(Icons.chat)),
//               Tab(icon: Icon(Icons.track_changes)),
//               Tab(icon: Icon(Icons.call)),
//             ],
//           ),
//         ),
//         body: TabBarView(
//           children: [
//             // TAB 1: CHATS
//             Column(
//               children: [
//                 const Padding(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: 12.0,
//                     vertical: 4.0,
//                   ),
//                   child: ListTile(
//                     leading: Icon(Icons.archive),
//                     title: Text(
//                       "Diarsipkan",
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: senders.length,
//                     itemBuilder: (context, index) {
//                       final sender = senders[index];

//                       return ListTile(
//                         leading: const CircleAvatar(child: Icon(Icons.person)),
//                         title: Text(
//                           sender.nama,
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         subtitle: Text(sender.ringkasanPesan),
//                         trailing: Text(
//                           sender.waktu,
//                           style: const TextStyle(
//                             color: Colors.grey,
//                             fontSize: 12,
//                           ),
//                         ),
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => DetailChat(
//                                 username: sender.nama,
//                                 waktu: sender.waktu,
//                               ),
//                             ),
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),

//             // TAB 2: STATUS / UPDATES
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const ListTile(
//                   leading: Icon(Icons.add_circle_outline_sharp, size: 40),
//                   title: Text(
//                     'My status',
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   subtitle: Text('Tap to add status update'),
//                 ),
//                 const Divider(),
//                 const Padding(
//                   padding: EdgeInsets.only(left: 16.0, top: 12.0, bottom: 8.0),
//                   child: Text(
//                     'Recent updates',
//                     style: TextStyle(
//                       color: Colors.grey,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 13,
//                     ),
//                   ),
//                 ),
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: statusList.length,
//                     itemBuilder: (context, index) {
//                       final status = statusList[index];
//                       return ListTile(
//                         leading: const CircleAvatar(child: Icon(Icons.person)),
//                         title: Text(
//                           status.nama,
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                         subtitle: Text(status.waktu),
//                         onTap: () {
//                           // 4. Arahkan ke DetailStatus menggunakan variabel 'status'
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (context) => DetailStatus(
//                                 username: status.nama,
//                                 waktu: status.waktu,
//                                 isiStatus: status.isiStatus,
//                               ),
//                             ),
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),

//             // TAB 3: CALLS
//             ListView(
//               padding: const EdgeInsets.all(16.0),
//               children: [
//                 const Text(
//                   'Favourites',
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 Container(
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(16.0),
//                   ),
//                   child: ListTile(
//                     leading: const CircleAvatar(
//                       backgroundColor: Color(0xFF00A884),
//                       child: Icon(Icons.person_add, color: Colors.black),
//                     ),
//                     title: const Text(
//                       'Add favourite',
//                       style: TextStyle(
//                         color: Colors.black,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     onTap: () {},
//                   ),
//                 ),
//                 const SizedBox(height: 24),
//                 const Text(
//                   'Recent',
//                   style: TextStyle(
//                     color: Colors.black,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 const ListTile(
//                   contentPadding: EdgeInsets.zero,
//                   leading: CircleAvatar(
//                     radius: 24,
//                     backgroundImage: AssetImage('assets/profile.png'),
//                   ),
//                   title: Text(
//                     'PT Bohlam Djaya',
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   subtitle: Row(
//                     children: [
//                       Icon(Icons.call_missed, color: Colors.red, size: 18),
//                       SizedBox(width: 4),
//                       Text('Missed (2)', style: TextStyle(color: Colors.red)),
//                     ],
//                   ),
//                   trailing: Text(
//                     '21/09/2026',
//                     style: TextStyle(color: Colors.grey, fontSize: 12),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


