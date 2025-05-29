
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';

import '../../../components/Bahamas_modal.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../provider/mp_team_provider.dart';
import '../widgets/mp_team_widget.dart';

class MPTeamScreen extends StatefulWidget {
  const MPTeamScreen({super.key});

  @override
  State<MPTeamScreen> createState() => _MPTeamScreenState();
}

class _MPTeamScreenState extends State<MPTeamScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Container(
          height: 100,
          padding: const EdgeInsets.only(top: 30, left: 15, right: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.4),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network(
                "",
                height: 50,
                width: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    AppAssets.men4,
                    height: 50,
                    width: 50,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
            title: const Text(
              "Esther Howard",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 15,
                ),
                const SizedBox(width: 3),
                Text(
                  "Bank location",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    // fontFamily: GoogleFonts.montserrat().fontFamily
                  ),
                ),
              ],
            ),
            trailing: SizedBox(
              width: 100,
              height: 18,
              child: Stack(
                children: [
                  Row(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {},
                            icon: Image.asset(
                              AppAssets.bellIcon,
                            ),
                          ),
                          // Notification badge
                          Positioned(
                            right: 15,
                            top: 0,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {
                        },
                        icon: Image.asset(
                          AppAssets.menuIcon,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Consumer<MpTeamProvider>(builder: (context, mpTeamProvider, child) {
        return ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  BahamasTextFormField(
                    hintText: "Search by name, email or role",
                    prefixIcon: Icon(Icons.search),
                  ),
                  hSizedBox1,
                  ...List.generate(mpTeamProvider.teamList.length, (index) {
                    final item = mpTeamProvider.teamList[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Slidable(
                        key: ValueKey(item.mail + index.toString()),
                        endActionPane: ActionPane(
                          motion: const DrawerMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (value) {
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (context) => BahamasModal(
                                    title: 'Are you sure?',
                                    message: 'Do you really want to permanently remove this member?',
                                    buttonText: 'Yes, Confirm',
                                    topColor: AppColors.red,
                                    imageUrl: AppAssets.deleteIcon,
                                    onButtonPressed: () {
                                      Navigator.pop(context);
                                    },
                                  ),
                                );
                              },
                              icon: Icons.delete,
                              label: 'Delete',
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                          ],
                        ),
                        child: MpTeamWidget(
                          isActivated: item.isActivated,
                          title: item.title,
                          role: item.role,
                          mail: item.mail,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            )
          ],
        );
      }),
    );
  }
}
