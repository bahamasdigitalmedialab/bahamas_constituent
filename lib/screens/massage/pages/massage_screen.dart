import 'package:bahamas_constituent/components/bahamas_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import '../../../small-widgets/app_assets.dart';
import '../../../small-widgets/app_colors.dart';
import '../../chats/pages/chat_screen.dart';
import '../provider/massage_provider.dart';

class ChatListItem1 {
  final ImageProvider<Object> avatar;
  final String name;
  final String lastMessage;
  final int unreadCount;

  ChatListItem1({
    required this.avatar,
    required this.name,
    required this.lastMessage,
    required this.unreadCount,
  });
}
class MassageScreen extends StatefulWidget {
  const MassageScreen({super.key});

  @override
  State<MassageScreen> createState() => _HomeTwoState();
}

class _HomeTwoState extends State<MassageScreen> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Massages',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                // Your Actions (user avatar)
                Padding(
                  padding: EdgeInsets.only(right: responsiveSize(8.0)),
                  child: CircleAvatar(
                    radius: responsiveSize(20),
                    backgroundImage: AssetImage(AppAssets.user1) as ImageProvider<Object>?,
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Container(
                            width: responsiveSize(10),
                            height: responsiveSize(10),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        body: Consumer<GroupListProvider>(
          builder: (context, groupProvider, child) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  const Padding(padding: EdgeInsets.only(top: 12)),
                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: responsiveSize(8.0)),
                              child: BahamasTextFormField(
                                hintText: 'Search name, email, or role',
                                prefixIcon: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 14.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        AppAssets.search2,
                                        width: 15.51,
                                        height: 15.51,
                                        color: Color(0XFF0D0221),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ),
                          )),
                      Expanded(flex: 1,
                        child: Padding(
                          padding: EdgeInsets.only(right: responsiveSize(8.0)),
                          child: CircleAvatar(
                            radius: 25,
                            backgroundColor: const Color(0XFF00778B),
                            child: Image.asset(AppAssets.filterIcon,width: 18,height: 18,),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 1),
                  const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.archive_outlined,
                          color: Color(0XFF00778B),
                          size: 30,
                        ),
                        SizedBox(width: 7),
                        Text('Archived',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 19)),
                      ],
                    ),
                  ),
                  SizedBox(height: responsiveSize(1.0)),
                  buildGroupChatList(
                    context,
                    groupProvider,
                    responsiveSize,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildGroupChatList(
      BuildContext context,
      GroupListProvider groupProvider,
      double Function(double) responsiveSize,
      ) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: groupProvider.chatItems.length,
      itemBuilder: (context, index) {
        final item = groupProvider.chatItems[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ChatScreen()),
            );
          },
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: responsiveSize(1.0)),
            child: buildGroupChatItem(
              context,
              item,
              index,
              groupProvider,
              responsiveSize,
            ),
          ),
        );
      },
    );
  }

  Widget buildGroupChatItem(
      BuildContext context,
      item,
      int index,
      GroupListProvider groupProvider,
      double Function(double) responsiveSize,
      ) {
    return Slidable(
      startActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          CustomSlidableAction(
            onPressed: (_) {},
            backgroundColor: const Color(0XFF3BB900),
            foregroundColor: Colors.white,
            child: Column(mainAxisAlignment: MainAxisAlignment.center,
               crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(AppAssets.archivedIcon1,width: 25,height: 25,)
              ],
            ),
          ),
        ],
      ),
      key: Key(item.name),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          CustomSlidableAction(
            onPressed: (_) async {
              bool? confirmDelete = await showDialog<bool>(
                context: context,
                builder: (BuildContext context) {
                  return
                    AlertDialog(
                    title: Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 24.0,
                          ),
                          child: Column(
                            children: [
                              Image.asset(
                                AppAssets.deleteIcon,
                              ),
                              const Text(
                                "Are you sure?",
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18),
                              ),
                              const SizedBox(
                                height: 7,
                              ),
                              Text(
                                textAlign: TextAlign.center,
                                'Are you sure you want to delete this chat?',
                                style: TextStyle(
                                    fontSize: 15, color: Colors.grey.shade800),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.of(context).pop(false);
                            },
                            child: Image.asset(AppAssets.cross2),
                          ),
                        ),
                      ],
                    ),
                    actions: [
                      Center(
                        child: TextButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(
                                const Color(0xFF00778B)),
                            padding: MaterialStateProperty.all<EdgeInsetsGeometry>(
                              const EdgeInsets.symmetric(
                                  horizontal: 20.0, vertical: 12.0),
                            ),
                          ),
                          child: const Text(
                            'Yes, Confirm',
                            style:
                            TextStyle(color: Colors.white, fontSize: 16.0),
                          ),
                        ),
                      )
                    ],
                  );
                },
              );
              if (confirmDelete == true) {
                groupProvider.removeItem(index);
              }
            },
            backgroundColor: const Color(0xFFFE4A49),
            foregroundColor: Colors.white,
            child: Column(crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppAssets.deleteSli,width: 25,height: 25,)
              ],
            ),
          ),
        ],
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: (index == 0 || index == 1)
                  ? const Color(0xFFF3F2FE)
                  : const Color(0XFFFFFFFF),
              borderRadius: BorderRadius.circular(responsiveSize(8.0)),
            ),
            padding: EdgeInsets.all(responsiveSize(8.0)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundImage: item.avatar,
                  radius: responsiveSize(25),
                ),
                SizedBox(width: responsiveSize(16.0)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: TextStyle(
                              fontSize: responsiveSize(16.0),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 6),
                          if (index == 0 || index == 1 || index == 2)
                            Container(
                              height: 25,
                              width: index == 0
                                  ? 30
                                  : index == 1
                                  ? 92
                                  : 75,
                              decoration: BoxDecoration(
                                color: const Color(0XFFE07819),
                                borderRadius: BorderRadius.circular(4.0),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(5.0),
                                child: Center(
                                  child: Text(
                                    index == 0
                                        ? "MP"
                                        : index == 1
                                        ? "Team Number"
                                        : "Constituent",
                                    style: const TextStyle(color: Colors.white, fontSize: 12,fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ),
                          Expanded(child: Container()),
                          SizedBox(width: responsiveSize(10.0)),
                          if (index == 0 || index == 1)
                            const Text(
                              "20:20",
                              style: TextStyle(
                                fontSize: 12.0,
                                color: Colors.grey,
                              ),
                            )
                          else
                            const Text(
                              "",
                              style: TextStyle(
                                fontSize: 12.0,
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item.lastMessage,
                              style: TextStyle(
                                fontSize: responsiveSize(14.0),
                                color: Colors.grey,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(height: 1),
                          SizedBox(width: responsiveSize(8.0)),
                          if (index == 0 || index == 1)
                            Padding(
                              padding: EdgeInsets.only(bottom: responsiveSize(6.0)),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: responsiveSize(8),
                                  vertical: responsiveSize(2),
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.circular(responsiveSize(10)),
                                ),
                                constraints: const BoxConstraints(minWidth: 20),
                                child: Center(
                                  child: Text(
                                    item.unreadCount > 999 ? '999+' : '${item.unreadCount}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12.0,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          else
                            Align(
                              alignment: Alignment.topRight,
                              child: Padding(
                                padding: EdgeInsets.only(bottom: responsiveSize(6.0)),
                                child: const Center(
                                  child: Text(
                                    'Monday',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.0,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (index == 0 || index == 1)
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                width: 3,
                height: 66,
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
        ],
      ),
    );
  }
}