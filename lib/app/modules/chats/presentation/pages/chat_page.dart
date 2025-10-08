import 'package:chatapp/app/modules/authentication/data/models/user_model.dart';
import 'package:chatapp/app/shared/classes/firestore.dart';
import 'package:chatapp/app/shared/components/custom_appbar_component.dart';
import 'package:chatapp/app/shared/components/custom_loading_component.dart';
import 'package:chatapp/app/shared/components/text_field_component.dart';
import 'package:chatapp/app/shared/constants/spacings/spacings.dart';
import 'package:chatapp/app/shared/extensions/log_extension.dart';
import 'package:chatapp/core/core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ChatPage extends StatefulHookConsumerWidget {
  final UserModel receipient;
  final UserModel sender;
  const ChatPage({super.key, required this.receipient, required this.sender});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChatPageState();
}

class _ChatPageState extends ConsumerState<ChatPage> {
  final TextEditingController _messageController = TextEditingController();

  late String chatId;

  @override
  void initState() {
    super.initState();
    _initializeChatRoom();
  }

  void _initializeChatRoom() async {
    chatId = widget.sender.id.hashCode <= widget.receipient.id.hashCode
        ? "${widget.sender.id}_${widget.receipient.id}"
        : "${widget.receipient.id}_${widget.sender.id}";

    // Create chat room if it doesn't exist.
    final chatRef = await FIRESTORE.readDocRef("chats", chatId);

    if (!(await chatRef.get()).exists) {
      await chatRef.set({
        'users': [widget.sender.id, widget.receipient.id],
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  void _sendMessage() async {
    if (_messageController.text.trim().isEmpty) return;

    await FIRESTORE.firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .add({
      'text': _messageController.text,
      'senderId': widget.sender.id,
      'timestamp': FieldValue.serverTimestamp(),
    });

    _messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      appBar: AppBarComponent(title: widget.receipient.name),
      builder: (context, colors, ref) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: CustomScrollView(
            slivers: [
              StreamBuilder<QuerySnapshot>(
                stream: FIRESTORE.firestore
                    .collection('chats')
                    .doc(chatId)
                    .collection('messages')
                    .orderBy('timestamp', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const SliverFillRemaining(
                      child: Center(child: CircularLoadingComponent()),
                    );
                  }

                  var messages = snapshot.data!.docs;

                  if (messages.isEmpty) {
                    return SliverList(
                      delegate: SliverChildListDelegate(
                        [
                          Container(
                            height: MediaQuery.of(context).size.height - 200,
                          )
                        ],
                      ),
                    );
                  }
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        var message =
                            messages[index].data() as Map<String, dynamic>;

                        bool isMe = message['senderId'] == widget.sender.id;

                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8.0, vertical: 4.0),
                          child: Align(
                            alignment: isMe
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: isMe ? Colors.blue : Colors.grey[300],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                message['text'],
                                style: TextStyle(
                                    color: isMe ? Colors.white : Colors.black),
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: messages.length,
                    ),
                  );
                },
              ),
              SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  children: [
                    SizedBox(
                      child: TextFieldComponent(
                        hint: "Type a message",
                        autofocus: true,
                        editingController: _messageController,
                        suffix: GestureDetector(
                          onTap: _sendMessage,
                          child: const Icon(Icons.send),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16.0),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
