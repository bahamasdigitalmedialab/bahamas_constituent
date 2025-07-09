import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';

import '../../../small-widgets/app_assets.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final Stream<List<ChatMessage>> _chatStream = Stream.periodic(
    Duration(seconds: 1),
    (count) => List.generate(count + 1, (index) => _generateChatMessage(index)),
  ).take(2);
  final List<ChatMessage> _messages = [];
  ChatMessage? _selectedMessageForDeletion;
  ChatMessage? _selectedMessageForReply;
  String _replyText = '';

  static ChatMessage _generateChatMessage(int index) {
    final sender =
        index % 2 == 0
            ? 'You'
            : index % 2 == 1
            ? ''
            : '';
    return ChatMessage(
      sender: sender,
      message:
          index % 3 == 1
              ? 'Hello Good Morning'
              : index % 3 == 1
              ? 'Hello Good Morning'
              : 'Hello Good Morning Andrew 😀😀😀',
      time: '09:41',
      isYou: sender == 'You',
      imageUrl:
          index % 3 == 0
              ? AppAssets.user1
              : index % 3 == 1
              ? AppAssets.user1
              : AppAssets.user1,
      replyTo: null,
    );
  }
  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    double responsiveSize(double size) {
      return size * (screenWidth / 375);
    }

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(150),
        child: Container(
          height: 120,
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
           // mainAxisAlignment: MainAxisAlignment.spaceBetween,
           // crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.black,
                  size: 24, // Set desired size
                ),
              ),

              SizedBox(width: responsiveSize(15)),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(right: responsiveSize(8.0)),
                      child: CircleAvatar(
                        radius: responsiveSize(20),
                        backgroundImage:
                        AssetImage(AppAssets.user1) as ImageProvider<Object>?,
                        child: Align(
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
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Wade Warren ',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0XFF0D0221),
                            fontWeight: FontWeight.w700,
                            fontFamily: GoogleFonts.poppins().fontFamily
                          ),
                        ),
                        Text(
                          '2 min ago',
                          style: TextStyle(fontSize: 12,fontWeight: FontWeight.w400,fontFamily: GoogleFonts.poppins().fontFamily,color: Color(0XFF555555)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Image.asset(
                  AppAssets.groupChats,
                  width: 20,
                  height: 20,
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: <Widget>[
          Center(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(7.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Today', style: TextStyle(color: Colors.black)),
                ),
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<List<ChatMessage>>(
              stream: _chatStream,
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  final messages = [...snapshot.data!, ..._messages];
                  return ListView.builder(
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      messages.sort((a, b) {
                        if (a.isYou && !b.isYou) {
                          return 1;
                        } else if (!a.isYou && b.isYou) {
                          return -1;
                        } else {
                          return 0;
                        }
                      });
                      return _buildChatMessage(
                        messages[index],
                        context,
                        index,
                        messages,
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else {
                  return Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildChatMessage(
    ChatMessage message,
    BuildContext context,
    int index,
    List<ChatMessage> messages,
  ) {
    final isSelectedForDeletion = _selectedMessageForDeletion == message;
    final isBeingRepliedTo = _selectedMessageForReply == message;

    return Dismissible(
      key: Key(message.hashCode.toString()),
      direction: DismissDirection.startToEnd,
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AlertDialog(
                    content: Column(
                      children: <Widget>[
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                            // setState(() {
                            //   _selectedMessageForReply = message;
                            //   _replyText =
                            //   '';
                            //   _messageController.text =
                            //   '';
                            // });
                          },
                          child: Row(
                            children: [
                              Image.asset(
                                AppAssets.replyLine,
                                width: 24,
                                height: 24,
                              ),
                              SizedBox(width: 8),
                              Text('Reply', style: TextStyle(fontSize: 19)),
                              SizedBox(width: 137),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Image.asset(
                                  AppAssets.crossMassage,
                                  width: 12.73,
                                  height: 12.73,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Row(
                            children: [
                              Icon(Icons.info_outline),
                              SizedBox(width: 8),
                              Text('Info', style: TextStyle(fontSize: 19)),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return
                                  AlertDialog(
                                    title: Stack(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 2.0,
                                          ),
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                AppAssets.block2,
                                                width: 95,
                                                height: 95,
                                              ),
                                              SizedBox(height: 10,),
                                              const Text(
                                                "Are you sure?",
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 18),
                                              ),
                                              const SizedBox(
                                                height: 10,
                                              ),
                                              Text(
                                                textAlign: TextAlign.center,
                                                'Do you want to block this person',
                                                style: TextStyle(
                                                    fontSize: 16, color: Colors.grey.shade800,
                                                    fontFamily: GoogleFonts.poppins().fontFamily,fontWeight: FontWeight.w400),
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
                                            child: Image.asset(AppAssets.cross2,width: 21.21,height: 21.21,),
                                          ),
                                        ),
                                      ],
                                    ),
                                    actions: [
                                      Center(
                                        child: TextButton(
                                          onPressed: () => Navigator.of(context).pop(true),
                                          style: ButtonStyle(
                                            backgroundColor: WidgetStateProperty.all<Color>(
                                                const Color(0xFF00778B)),
                                            padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
                                              const EdgeInsets.symmetric(
                                                  horizontal: 57.0, vertical: 12.0),
                                            ),
                                          ),
                                          child: const Text(
                                            'Block',
                                            style:
                                            TextStyle(color: Colors.white, fontSize: 16.0),
                                          ),
                                        ),
                                      )
                                    ],
                                  );
                              },
                            );
                          },
                          child: Row(
                            children: [
                              Image.asset(
                                AppAssets.blockLIne,
                                height: 23.5,
                                width: 24.5,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Block',
                                style: TextStyle(
                                  fontSize: 19,
                                  color: Color(0XFFC08B2C),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
          return false;
        }
        return null;
      },
      background: Icon(Icons.menu, color: Colors.grey),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Align(
          alignment:
              message.isYou ? Alignment.centerRight : Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!message.isYou)
                GestureDetector(
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 4.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 20,
                    ),
                  ),
                ),
              Container(
                width: 250,
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color:
                      isSelectedForDeletion
                          ? Colors.red.shade100
                          : (isBeingRepliedTo
                              ? Colors.blue.shade100
                              : (message.isYou ? Colors.white : Colors.white)),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (message.replyTo != null) ...[
                      Text(
                        'Replying to ${message.replyTo!.sender}:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: message.isYou ? Colors.black : Colors.black54,
                        ),
                      ),
                      Text(
                        message.replyTo!.message,
                        style: TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          color: message.isYou ? Colors.black : Colors.black54,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: 1),
              Container(
                width: 250,
                padding: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color:
                      isSelectedForDeletion
                          ? Colors.red.shade100
                          : (isBeingRepliedTo
                              ? Colors.blue.shade100
                              : (message.isYou
                                  ? Color(0XFFFCEBE1)
                                  : Colors.blue.shade50)),
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(height: 4.0),
                    Text(
                      message.message,
                      style: TextStyle(
                        fontSize: 16.0,
                        color: message.isYou ? Colors.black : Colors.black,
                      ),
                    ),
                    if (message.isYou)SizedBox.shrink(),
                    SizedBox(height: 4.0),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            message.time,
                            style: TextStyle(
                              fontSize: 12.0,
                              color:
                                  message.isYou
                                      ? Color(0XFF00778B)
                                      : Color(0XFF00778B),
                            ),
                          ),
                          SizedBox(width: 4.0),
                          Image.asset(
                            AppAssets.checkIcon,
                            height: 16.0,
                            width: 16.0,
                            color:
                                message.isYou
                                    ? Color(0XFF00778B)
                                    : Color(0XFF00778B),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_selectedMessageForReply != null)
          Container(
            padding: EdgeInsets.all(8.0),
            margin: EdgeInsets.only(bottom: 8.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Replying to ${_selectedMessageForReply!.sender}:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  _selectedMessageForReply!.message,
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedMessageForReply = null;
                      _messageController.text = _replyText;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(14.0),
          child: Row(
            children: <Widget>[
              Icon(Icons.add),
              SizedBox(width: 9),
              Expanded(
                child: TextField(
                  controller: _messageController,
                  onChanged: (text) {
                    setState(() {
                      _replyText = text;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Type a message',
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                    filled: true,
                    fillColor: Colors.grey.shade50,
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.camera_alt_outlined),
                onPressed: () {},
              ),
              if (_messageController.text.isEmpty)
                IconButton(
                  icon: Icon(Icons.keyboard_voice_outlined),
                  onPressed: () {},
                )
              else
                Container(
                  decoration: BoxDecoration(
                    color: Colors.deepOrangeAccent,
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.send, color: Colors.white),
                    onPressed: () {
                      if (_messageController.text.isNotEmpty) {
                        setState(() {
                          String messageToSend = _messageController.text;
                          ChatMessage? replyTo = _selectedMessageForReply;
                          if (_selectedMessageForReply != null) {
                            messageToSend = messageToSend;
                            //_selectedMessageForReply = null;
                          }
                          _messages.add(
                            ChatMessage(
                              sender: 'You',
                              message: messageToSend,
                              time: DateTime.now().toString(),
                              isYou: true,
                              imageUrl: '',
                              replyTo: replyTo,
                            ),
                          );
                          _messageController.clear();
                          _replyText = '';
                          _selectedMessageForReply = null;
                        });
                      }
                    },
                  ),
                ),
            ],
          ),
        ),
        SizedBox(height: MediaQuery.of(context).padding.bottom + 5,)
      ],
    );
  }
}

class ChatMessage {
  final String sender;
  final String message;
  final String time;
  final bool isYou;
  final String imageUrl;
  final ChatMessage? replyTo;

  ChatMessage({
    required this.sender,
    required this.message,
    required this.time,
    required this.isYou,
    required this.imageUrl,
    this.replyTo,
  });
}
