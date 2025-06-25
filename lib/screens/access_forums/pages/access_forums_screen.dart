
import 'package:bahamas_constituent/screens/access_forums/provider/access_forums_provider.dart';
import 'package:flutter/material.dart';

import '../../../components/Common_appbar.dart';
import '../../../components/bahamas_text_field.dart';
import '../../../components/sizes_box.dart';
import '../../../utils/app_imports.dart';
import '../../health/pages/health.dart';
import '../widgets/access_forums_widget.dart';

class AccessForumsScreen extends StatefulWidget {
  const AccessForumsScreen({super.key});

  @override
  State<AccessForumsScreen> createState() => _AccessForumsScreenState();
}

class _AccessForumsScreenState extends State<AccessForumsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
final provider = Provider.of<AccessForumsProvider>(context, listen: false);
provider.fetchForum(context);
    },);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AccessForumsProvider>();
    final data = provider.filteredForumListModel?.docs;
    return Scaffold(
      appBar: CommonAppbar(title: "Access Forums"),
      body: provider.isLoading ? Center(child: CircularProgressIndicator(),):
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: RefreshIndicator(
          onRefresh:() => provider.fetchForum(context),
          child: ListView(
            // shrinkWrap: true,
            // physics: NeverScrollableScrollPhysics(),
            children: [
              SizedBox(
                // height:100,
                child: BahamasTextFormField(
// validator: null,
                  controller: provider.queryController,
                  isValidator: false,
                  onChanged: (value) {

                    provider.filterForums(value);
                  },
                  hintText: "Search",
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: provider.queryController.text != "" ?
                  InkWell(
                      onTap: () {
                        FocusManager.instance.primaryFocus?.unfocus();
                        provider.queryController.clear();
                        provider.filterForums("");
                      },
                      child: Icon(Icons.cancel_outlined)) : SizedBox(),
                ),
              ),
              // BahamasTextFormField(
              //   controller: provider.queryController,
              //   hintText: "Search",
              //   isValidator: false,
              //   prefixIcon: Icon(Icons.search),
              //   onChanged: (value) {
              //     provider.filterForums(value);
              //   },
              // ),
              hSizedBox1,

             data == null  ?Center(child: BahamasTextWidget(text: "No Data Found"),) : Consumer<AccessForumsProvider>(builder: (context, value, child) {
                final forumList = value.forumModel?.docs;
                return ListView.builder(
                  itemCount: data.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                  final forumData = forumList?[index];
                  return   AccessForumsWidget(
                    title: forumData?.name ?? "",
                 time: changeDateFormatHr(forumData!.updatedAt),
                 newThreadsNumber: forumData.newThreadCount.toString(),
                 membersNumber: forumData.totalMembers.toString(),
                 threadsNumber: forumData.totalThreads.toString(),
                 commentsNumber: forumData.totalComments.toString(),
                 onTap: () => Navigator.pushNamed(context,AppRoutes.threadList, arguments: {
                   "title" : forumData.name,
                   "forumID" : forumData.id,
                 }),
                  );
                },);
              },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
