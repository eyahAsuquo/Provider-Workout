import 'package:flutter/material.dart';
import 'package:guest_list_app/provider_state/guest_provider.dart';
import 'package:guest_list_app/provider_state/theme_provider.dart';
import 'package:guest_list_app/widgets/build_summary_card.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _guestName = TextEditingController();

  //helper Method//
  void _submitData() {
    final name = _guestName.text;
    final provider = context.read<GuestProvider>();

    if (name.isEmpty) return;
    if (provider.isDuplicate(name)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("This guest is already on the list!"),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    provider.addGuest(name);
    _guestName.clear();
  }

  @override
  void dispose() {
    super.dispose();
    _guestName.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final guestCount = context.select<GuestProvider, int>(
      (provider) => provider.totalGuest,
    );

    final vipCount = context.select<GuestProvider, int>(
      (provider) => provider.vipCount,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Guest Manager"),
        centerTitle: true,
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, value, child) {
              return IconButton(
                onPressed: () {
                  context.read<ThemeProvider>().toggleTheme();
                },
                icon: Icon(
                  value.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                BuildSummaryChip(
                  label: 'Total',
                  count: guestCount,
                  color: Colors.blue,
                ),

                BuildSummaryChip(
                  label: "VIP",
                  count: vipCount,
                  color: Colors.amber,
                ),
              ],
            ),

            Expanded(
              child: Consumer<GuestProvider>(
                builder: (context, value, child) => ListView.builder(
                  itemCount: value.guest.length,

                  itemBuilder: (context, index) {
                    final currentGuest = value.guest[index];
                    final provider = context.read<GuestProvider>();
                    return ListTile(
                      leading: IconButton(
                        onPressed: () {
                          if (!currentGuest.isVip && provider.vipCount >= 5) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("VIP limit reached!"),
                                backgroundColor: Colors.redAccent,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          } else {
                            context.read<GuestProvider>().toggleView(index);
                          }
                        },
                        icon: Icon(
                          Icons.star,
                          color: currentGuest.isVip
                              ? Colors.amber
                              : Colors.grey,
                        ),
                      ),
                      title: Text(
                        value.guest[index].name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: currentGuest.isVip ? .bold : .normal,
                        ),
                      ),

                      trailing: IconButton(
                        onPressed: () {
                          context.read<GuestProvider>().removeGuest(index);
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    );
                  },
                ),
              ),
            ),
            TextField(
              controller: _guestName,
              onSubmitted: (value) {
                _submitData();
              },
              textInputAction: TextInputAction.go,
              decoration: InputDecoration(hintText: "Enter Guest name"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                _submitData();
              },
              child: Text("Add Name"),
            ),
          ],
        ),
      ),
    );
  }
}
