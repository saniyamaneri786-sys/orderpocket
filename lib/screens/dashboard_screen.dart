import 'package:flutter/material.dart';
import 'login_screen.dart';

class DashboardScreen extends StatelessWidget {
  final String userName;

  const DashboardScreen({super.key, required this.userName});

  // Temporary sample data
  final double todaySales=12500;
  final double todayExpenses=4200;

  // Hourly sales data for the bar chart
  final List hourlySales = const [
  {'hour': '10AM', 'amount': 1200},
  {'hour': '12PM', 'amount': 2800},
  {'hour': '2PM', 'amount': 3500},
  {'hour': '4PM', 'amount': 1800},
  {'hour': '6PM', 'amount': 3200},
  ];

  // Top selling items for the right-side panel
  final List topItems = const [
  {'name': 'Masala Chai', 'sold': 45},
  {'name': 'Vada Pav', 'sold': 38},
  {'name': 'Cold Coffee', 'sold': 22},
  {'name': 'Sandwich', 'sold': 15},
  ];

  @override
  Widget build(BuildContext context) {
  // Profit is calculated automatically
  final double todayProfit=todaySales-todayExpenses;

  return Scaffold(
    appBar:AppBar(
      title:Text('OrderPocket•$userName'),
      backgroundColor:Colors.purple,
      foregroundColor:Colors.white,
      actions:[
        IconButton(
          icon:const Icon(Icons.logout),
          tooltip:'Logout',
          onPressed:(){
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder:(context)=>const LoginScreen()),
            );
          },
        ),
      ],
    ),
    body:SingleChildScrollView(
      padding:const EdgeInsets.all(16.0),
      child:Column(
        crossAxisAlignment:CrossAxisAlignment.start,
        children:[
          const Text(
            "Today's Overview",
            style:TextStyle(fontSize:20,fontWeight:FontWeight.bold),
           ),
          const SizedBox(height:12),

          // 1. TOP ROW: 3 KPI Summary Cards
          Row(
            children:[
              Expanded(
                child:_buildSummaryCard(
                  title:"Today's Sale",
                  amount:'₹${todaySales.toStringAsFixed(0)}',
                  color:Colors.purple,
                  icon:Icons.trending_up,
                ),
              ),
              const SizedBox(width:8),
              Expanded(
                child:_buildSummaryCard(
                  title:'Expenses',
                  amount:'₹${todayExpenses.toStringAsFixed(0)}',
                  color:Colors.red,
                  icon:Icons.money_off,
                ),
              ),
              const SizedBox(width:8),
              Expanded(
                child:_buildSummaryCard(
                  title:'Profit',
                  amount:'₹${todayProfit.toStringAsFixed(0)}',
                  color:Colors.green,
                  icon:Icons.account_balance_wallet,
                ),
              ),
            ],
          ),
          const SizedBox(height:24),

          // 2. BOTTOM SECTION: Hourly Chart+Top Items
          Row(
            crossAxisAlignment:CrossAxisAlignment.start,
            children: [
            // LEFT: Hourly Sales Analysis Chart
            Expanded(
              flex:3,
              child:Card(
                elevation: 5,
                child:Padding(
                  padding:const EdgeInsets.all(12.0),
                  child:Column(
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children:[
                      const Text(
                        'Hourly Sales',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height:16),
                      SizedBox(
                        height:180,
                        child: Row(
                          mainAxisAlignment:MainAxisAlignment.spaceAround,
                          crossAxisAlignment:CrossAxisAlignment.end,
                          children: hourlySales.map((data) {
                            // Convert amount into a bar height
                            double barHeight=(data['amount']/3500)*130;
                            return Column(
                              mainAxisAlignment:MainAxisAlignment.end,
                              children: [
                                Text(
                                  '₹${data['amount']}',
                                  style: const TextStyle(fontSize:10),
                                ),
                                const SizedBox(height:4),
                                Container(
                                  width:22,
                                  height:barHeight,
                                  decoration:BoxDecoration(
                                    color:Colors.purple,
                                    borderRadius:BorderRadius.circular(4),
                                  ),
                                ),
                                const SizedBox(height:6),
                                Text(
                                  data['hour'],
                                  style:const TextStyle(fontSize:11),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),

              // RIGHT: Top Selling Items
            Expanded(
              flex:2,
              child:Card(
                elevation:5,
                child: Padding(
                  padding:const EdgeInsets.all(12.0),
                  child:Column(
                    crossAxisAlignment:CrossAxisAlignment.start,
                    children:[
                      const Text(
                        'Top Items',
                        style:TextStyle(
                          fontSize:16,
                          fontWeight:FontWeight.bold,
                         ),
                      ),
                      const SizedBox(height:12),
                      // Loop through topItems and build a row for each one
                      ...topItems.map((item){
                        return Padding(
                          padding:const EdgeInsets.symmetric(vertical:6.0),
                          child:Row(
                            mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                            children:[
                              Expanded(
                                child:Text(
                                  item['name'],
                                  style: const TextStyle(fontSize: 13),
                                  overflow: TextOverflow.ellipsis,
                                 ),
                              ),
                              Text(
                                '${item['sold']}',
                                style:const TextStyle(
                                  fontWeight:FontWeight.bold,
                                  color:Colors.purple,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
          ),
        ],
      ),
    ),
  );
  }

  // Reusable helper method so we don't write the same Card code 3 times
  Widget _buildSummaryCard({
    required String title,
    required String amount,
    required Color color,
    required IconData icon,
  }) {
    return Card(
      elevation:2,
      child: Padding(
        padding:const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children:[
            Icon(icon,color:color,size:24),
            const SizedBox(height:8),
            Text(
              title,
              style: const TextStyle(fontSize:12, color: Colors.grey),
            ),
            const SizedBox(height:4),
            Text(
              amount,
              style:TextStyle(
                fontSize:16,
                fontWeight:FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}