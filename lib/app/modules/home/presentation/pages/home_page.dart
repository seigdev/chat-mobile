import 'package:chatapp/app/modules/authentication/domain/service/authentication_service.dart';
import 'package:chatapp/app/modules/authentication/presentation/pages/login_page.dart';
import 'package:chatapp/app/modules/chats/presentation/pages/chat_page.dart';
import 'package:chatapp/app/modules/home/domain/provider/users_provider.dart';
import 'package:chatapp/app/shared/shared.dart';
import 'package:chatapp/core/core.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomePage extends HookConsumerWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final friends = ref.watch(friendsProvider);

    final user = ref.watch(userProvider);

    return ThemeBuilder(
      appBar: AppBarComponent(
        hasLeading: true,
        title: "Chat App",
        actions: [
          GestureDetector(
            onTap: () {
              CacheStorage.clear();
              pushToAndClearStack(const LoginPage());
            },
            child: const Icon(
              Icons.logout_rounded,
              color: Color(0xFF444B6E),
            ),
          )
        ],
      ),
      builder: (context, colors, ref) {
        return SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: friends.when(
              data: (response) {
                if (response.error) {
                  return Center(
                    child: ErrorUIComponent(error: response.message),
                  );
                }

                final data = response.data;

                final users_ = data!.where((d) => d.id != user!.id).toList();

                return Wrap(
                  children: List.generate(
                    users_.length,
                    (index) {
                      return GestureDetector(
                        onTap: () {
                          pushTo(ChatPage(
                              receipient: users_[index], sender: user!));
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5.0),
                          child: Chip(
                            label: BaseText(users_[index].name),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
              error: (error, stack) {
                return Center(
                  child: ErrorUIComponent(error: "$error"),
                );
              },
              loading: () {
                return const CircularLoadingComponent();
              },
            ),
          ),
        );
      },
    );
  }
}
