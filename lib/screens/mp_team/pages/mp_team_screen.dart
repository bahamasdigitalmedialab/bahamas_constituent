
import 'package:bahamas_constituent/components/bahamas_text_widget.dart';
import 'package:bahamas_constituent/screens/my_profile/provider/profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/sizes_box.dart';
import '../../../small-widgets/app_assets.dart';
import '../../home/pages/profile_drawer.dart';
import '../provider/mp_team_provider.dart';
import '../widgets/mp_team_widget.dart';

class MPTeamScreen extends StatefulWidget {
  const MPTeamScreen({super.key});

  @override
  State<MPTeamScreen> createState() => _MPTeamScreenState();
}

class _MPTeamScreenState extends State<MPTeamScreen> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
final provider = Provider.of<MpTeamProvider>(context, listen: false);

provider.fetchMpTeam();

    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final TeamProvider = context.watch<MpTeamProvider>();

    return Scaffold(

    key: _key,
    drawer: ProfileDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Consumer<ProfileProvider>(
          builder: (context, value, child) {
            final profileData = value.profile;
            return   Container(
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
                 profileData?.image ?? "" ,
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
              title: Text(
                profileData?.name ?? "",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              // subtitle: Row(
              //   mainAxisAlignment: MainAxisAlignment.start,
              //   children: [
              //     const Icon(
              //       Icons.location_on_outlined,
              //       size: 15,
              //     ),
              //     const SizedBox(width: 3),
              //     Text(
              //       "Bank location",
              //       style: TextStyle(
              //         fontSize: 12,
              //         fontWeight: FontWeight.bold,
              //         // fontFamily: GoogleFonts.montserrat().fontFamily
              //       ),
              //     ),
              //   ],
              // ),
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
                              onPressed: () {

                              },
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
                            _key.currentState?.openDrawer();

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
            ));
          },

          ),
        ),

      body: Consumer<MpTeamProvider>(builder: (context, mpTeamProvider, _) {
        final hasData = mpTeamProvider.filteredMpTeamList?.docs != null &&
            mpTeamProvider.filteredMpTeamList!.docs.isNotEmpty;

        return RefreshIndicator(
          onRefresh: () => mpTeamProvider.fetchMpTeam(),
          child: ListView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    BahamasTextFormField(
                      isValidator: false,
                      controller: TeamProvider.filterKeyController,
                      suffixIcon: TeamProvider.filterKeyController.text != ""
                          ? InkWell(
                          onTap: () {
                            FocusManager.instance.primaryFocus?.unfocus();
                            TeamProvider.filterKeyController.clear();
                            TeamProvider.filterMembers("");
                          },
                          child: Icon(Icons.cancel_outlined))
                          : SizedBox(),

                      hintText: "Search by name, email or role",
                      prefixIcon: Icon(Icons.search),
                      onChanged: (value) {
                        TeamProvider.filterMembers(value);
                      },
                    ),
                    hSizedBox1,
                    if(hasData == false)
                      Center(
                        child: BahamasTextWidget(text: "No Mp Team Found"),),
                    if(hasData == true)
                      ...List.generate(mpTeamProvider.filteredMpTeamList?.docs.length ??
                          0, (index) {
                        final item = mpTeamProvider.filteredMpTeamList?.docs[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Slidable(
                            key: ValueKey(item!.email + index.toString()),
                            // endActionPane: ActionPane(
                            //   motion: const DrawerMotion(),
                            //   children: [
                            //     SlidableAction(
                            //       onPressed: (value) {
                            //         showDialog(
                            //           context: context,
                            //           barrierDismissible: false,
                            //           builder: (context) =>
                            //               BahamasModal(
                            //                 title: 'Are you sure?',
                            //                 message: 'Do you really want to permanently remove this member?',
                            //                 buttonText: 'Yes, Confirm',
                            //                 topColor: AppColors.red,
                            //                 imageUrl: AppAssets.deleteIcon,
                            //                 onButtonPressed: () {
                            //                   Navigator.pop(context);
                            //                 },
                            //               ),
                            //         );
                            //       },
                            //       icon: Icons.delete,
                            //       label: 'Delete',
                            //       backgroundColor: Colors.red,
                            //       foregroundColor: Colors.white,
                            //     ),
                            //   ],
                            // ),
                            child: MpTeamWidget(
                              isActivated: false,
                              title: item.name,
                              workIn: item.workIn,
                              role: item.roles.toString(),
                              mail: item.email,
                            ),
                          ),
                        );
                      }),
                  ],
                ),
              )
            ],
          ),
        );
      }),
    );
  }
}
